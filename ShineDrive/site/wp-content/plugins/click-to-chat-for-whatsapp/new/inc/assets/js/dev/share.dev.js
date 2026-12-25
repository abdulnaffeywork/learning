/* global gtag, ga, __gaTracker, dataLayer, gtag_report_conversion, fbq */
// Click to Chat - Share

( function htCtcShareModule ( ctcJq ) {

	function handleShareReady () {

		var url = window.location.href;

		var isMobile = 'no';
		var is_iphone = 'no';
		try {
			// Where user can install app.
			// instead: /Android|webOS|...|Opera Mini/i.test(navigator.userAgent)
			const mobileUserAgentPattern =
				/Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i;
			if (
				typeof navigator.userAgent !== 'undefined' &&
				navigator.userAgent.match( mobileUserAgentPattern )
			) {
				isMobile = 'yes';

				// if iphone
				if ( navigator.userAgent.match( /iPhone/i ) ) {
					is_iphone = 'yes';
				}

				// // if iphone chrome
				// if (navigator.userAgent.match(/CriOS/i)) {
				// }
				// // or
				// if (/iPhone/.test(navigator.userAgent) && /CriOS/.test(navigator.userAgent)) {
				// }
			}
		} catch ( error ) {
			console.warn( 'navigator.userAgent unavailable while detecting share mode', error );
		}

		if ( 'no' === isMobile ) {
			// isMobile yes/no,  desktop > 1025
			isMobile =
				typeof screen.width !== 'undefined' && screen.width > 1025 ? 'no' : 'yes';
		}

		var post_title = typeof document.title !== 'undefined' ? document.title : '';

		function shareHtCtc () {
			var ht_ctc_share = document.querySelector( '.ht-ctc-share' );
			if ( ht_ctc_share ) {
				shareDisplay( ht_ctc_share );
				ht_ctc_share.addEventListener( 'click', function handleShareButtonClick () {
					htCtcShareClick( ht_ctc_share );
				} );
			}

			// shortcode
			document.addEventListener( 'click', function handleShareShortcodeClick ( event ) {
				const target = event.target.closest( '.ht-ctc-sc-share' );
				if ( ! target ) { return; }

				var data_link = target.getAttribute( 'data-ctc-link' );
				data_link = encodeShareLink( data_link );

				// open only WhatsApp share links, as the shortcode prints them (api or web).
				// a look-alike element added in post content can't open javascript: or other sites
				if (
					0 !== data_link.indexOf( 'https://api.whatsapp.com/send' ) &&
					0 !== data_link.indexOf( 'https://web.whatsapp.com/send' )
				) {
					console.warn( 'Click to Chat: blocked unsafe share link' );
					return;
				}
				window.open( data_link, '_blank', 'noopener' );

				// analytics
				share_analytics( target );
			} );
		}
		shareHtCtc();

		// Hide based on device
		function shareDisplay ( element ) {
			const cssStyles = element.getAttribute( 'data-css' );
			if ( isMobile === 'yes' ) {
				var display_mobile = element.getAttribute( 'data-display_mobile' );
				if ( 'show' === display_mobile ) {
					// remove desktop style
					var removeDesktopShare = document.querySelector( '.ht_ctc_desktop_share' );
					if ( removeDesktopShare ) {
						removeDesktopShare.remove();
					}

					var position_mobile = element.getAttribute( 'data-position_mobile' );
					element.style.cssText = position_mobile + cssStyles;
					display( element );
				}
			} else {
				var display_desktop = element.getAttribute( 'data-display_desktop' );
				if ( 'show' === display_desktop ) {
					// remove mobile style
					var removeMobileShare = document.querySelector( '.ht_ctc_mobile_share' );
					if ( removeMobileShare ) {
						removeMobileShare.remove();
					}

					var position = element.getAttribute( 'data-position' );
					element.style.cssText = position + cssStyles;
					display( element );
				}
			}
		}

		// jQuery animates the size while it shows or hides. Without jQuery the elements just
		// appear or hide. The CSS entry effects (center, corner) run either way.
		function showElements ( elements, duration ) {
			if ( ctcJq ) {
				ctcJq( elements )
					.show( duration );
				return;
			}
			elements.forEach( ( el ) => {
				el.style.display = '';
				if ( 'none' === window.getComputedStyle( el ).display ) {
					el.style.display = 'block';
				}
			} );
		}

		function hideElements ( elements, duration ) {
			if ( ctcJq ) {
				ctcJq( elements )
					.hide( duration );
				return;
			}
			elements.forEach( ( el ) => {
				el.style.display = 'none';
			} );
		}

		function display ( element ) {
			// p.style.display = "block";
			try {
				var dt = parseInt( element.getAttribute( 'data-show_effect' ) );

				// var dt = parseInt( element.getAttribute( 'data-show_effect' ), 10 );
				showElements( [ element ], dt );
			} catch ( error ) {
				console.warn( 'Share display fallback triggered', error );
				element.style.display = 'block';
			}

			// hover effect
			ht_ctc_share_things( element );
		}

		function ht_ctc_share_things ( element ) {
			// animations
			var animateclass = element.getAttribute( 'data-an_type' );
			var an_time = element.classList.contains( 'ht_ctc_entry_animation' ) ?
				1200 :
				120;

			setTimeout( function runShareAnimation () {
				element.classList.add( 'ht_ctc_animation', animateclass );
			}, an_time );

			// hover effects
			document.querySelectorAll( '.ht-ctc-share' )
				.forEach( ( el ) => {
					el.addEventListener( 'mouseenter', function showShareHoverCta () {
						showElements( document.querySelectorAll( '.ht-ctc-share .ht-ctc-cta-hover' ), 220 );
					} );
					el.addEventListener( 'mouseleave', function hideShareHoverCta () {
						hideElements( document.querySelectorAll( '.ht-ctc-share .ht-ctc-cta-hover' ), 100 );
					} );
				} );
		}

		// floating style - click
		function htCtcShareClick ( values ) {
			// link
			share_link( values );

			// analytics
			share_analytics( values );
		}

		// analytics
		function share_analytics ( values ) {

			var id = values.getAttribute( 'data-share_text' );

			// Google Analytics
			var ga_category = 'Click to Chat for WhatsApp';
			var ga_action = 'share: ' + id;
			var ga_label = post_title + ', ' + url;

			// if ga_enabled
			if ( 'yes' === values.getAttribute( 'data-is_ga_enable' ) ) {
				if ( typeof gtag !== 'undefined' ) {
					gtag( 'event', ga_action, {
						event_category: ga_category,
						event_label: ga_label,
					} );
				} else if ( typeof ga !== 'undefined' && typeof ga.getAll !== 'undefined' ) {
					var tracker = ga.getAll();
					tracker[ 0 ].send( 'event', ga_category, ga_action, ga_label );

					// ga('send', 'event', ga_category, ga_action, ga_label);
				} else if ( typeof __gaTracker !== 'undefined' ) {
					__gaTracker( 'send', 'event', ga_category, ga_action, ga_label );
				}
			}

			// dataLayer
			if ( typeof dataLayer !== 'undefined' ) {
				dataLayer.push( {
					event: 'Click to Chat',
					event_category: ga_category,
					event_label: ga_label,
					event_action: ga_action,
				} );
			}

			// google ads - call conversation code
			if ( 'yes' === values.getAttribute( 'data-ga_ads' ) ) {
				if ( typeof gtag_report_conversion !== 'undefined' ) {
					gtag_report_conversion();
				}
			}

			// FB Pixel
			if ( 'yes' === values.getAttribute( 'data-is_fb_pixel' ) ) {
				if ( typeof fbq !== 'undefined' ) {
					fbq( 'trackCustom', 'Click to Chat by HoliThemes', {
						Category: 'Click to Chat for WhatsApp',
						return_type: 'share',
						ID: id,
						Title: post_title,
						URL: url,
					} );
				}
			}
		}

		// floating: encode the text so & and # don't end the message.
		// %XX is kept as is: settings may hold typed codes, e.g. %0A for a new line.
		function encodeShareText ( text ) {
			return ( text || '' ).split( /(%[0-9a-f]{2})/i )
				.map( ( part, i ) => ( i % 2 ? part : encodeURIComponent( part ) ) )
				.join( '' );
		}

		// shortcode: the link comes ready made, encode what follows ?text= as a whole.
		function encodeShareLink ( link ) {
			var parts = String( link )
				.split( '?text=' );
			var base = encodeURI( parts.shift() );
			return parts.length ? base + '?text=' + encodeURIComponent( parts.join( '?text=' ) ) : base;
		}

		// link share
		function share_link ( values ) {
			var share_text = values.getAttribute( 'data-share_text' );
			var webandapi = values.getAttribute( 'data-webandapi' );

			// web/api.whatsapp or api.whatsapp
			var share_nav = 'api';
			if ( 'webapi' === webandapi ) {
				share_nav = isMobile === 'yes' ? 'api' : 'web';
			}
			var base_link = 'https://' + share_nav + '.whatsapp.com/send';

			var target = '_blank';

			// if its an iphone, then target is _self
			if ( is_iphone === 'yes' ) {
				target = '_self';
			}

			window.open( base_link + '?text=' + encodeShareText( share_text ), target, 'noopener' );
		}
	}

	// ready
	if ( document.readyState !== 'loading' ) {
		handleShareReady();
	} else {
		document.addEventListener( 'DOMContentLoaded', handleShareReady );
	}

	// jQuery is used only for the show/hide effect, null if it is not loaded.
} )( typeof jQuery === 'function' ? jQuery : null );
