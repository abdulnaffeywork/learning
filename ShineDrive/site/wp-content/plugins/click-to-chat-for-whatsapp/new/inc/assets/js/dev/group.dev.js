/* global gtag, ga, __gaTracker, dataLayer, gtag_report_conversion, fbq */
// Click to Chat - Group
( function htCtcGroupModule ( ctcJq ) {

	function handleGroupReady () {

		var url = window.location.href;
		var is_mobile = typeof screen.width !== 'undefined' && screen.width > 1024 ? 'no' : 'yes';
		var post_title = typeof document.title !== 'undefined' ? document.title : '';

		function group_ht_ctc () {
			var ht_ctc_group = document.querySelector( '.ht-ctc-group' );
			if ( ht_ctc_group ) {
				group_display( ht_ctc_group );

				// click
				ht_ctc_group.addEventListener( 'click', function handleGroupButtonClick () {
					// link
					var base_link = 'https://chat.whatsapp.com/';
					var group_id = ht_ctc_group.getAttribute( 'data-group_id' ) || '';
					window.open( base_link + group_id, '_blank', 'noopener' );

					// analytics
					group_analytics( ht_ctc_group );
				} );
			}

			// shortcode - click
			document.addEventListener( 'click', function handleGroupShortcodeClick ( event ) {
				const target = event.target.closest( '.ht-ctc-sc-group' );
				if ( ! target ) { return; }

				var data_link = target.getAttribute( 'data-ctc-link' );
				data_link = encodeURI( data_link );

				// open only WhatsApp group links, as the shortcode prints them.
				// a look-alike element added in post content can't open javascript: or other sites
				if ( 0 !== data_link.indexOf( 'https://chat.whatsapp.com/' ) ) {
					console.warn( 'Click to Chat: blocked unsafe group link' );
					return;
				}
				window.open( data_link, '_blank', 'noopener' );

				group_analytics( target );
			} );
		}
		group_ht_ctc();

		// Hide based on device
		function group_display ( element ) {
			const cssStyles = element.getAttribute( 'data-css' );
			if ( is_mobile === 'yes' ) {
				var display_mobile = element.getAttribute( 'data-display_mobile' );
				if ( 'show' === display_mobile ) {
					// remove desktop style
					var removeDesktopGroup = document.querySelector( '.ht_ctc_desktop_group' );
					if ( removeDesktopGroup ) {
						removeDesktopGroup.remove();
					}

					var position_mobile = element.getAttribute( 'data-position_mobile' );
					element.style.cssText = position_mobile + cssStyles;
					display( element );
				}
			} else {
				var display_desktop = element.getAttribute( 'data-display_desktop' );
				if ( 'show' === display_desktop ) {
					// remove mobile style
					var removeMobileGroup = document.querySelector( '.ht_ctc_mobile_group' );
					if ( removeMobileGroup ) {
						removeMobileGroup.remove();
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

		/**
		 * display
		 * animations
		 * cta hover effects
		 */
		function display ( element ) {
			// p.style.display = "block";
			try {
				// var dt = parseInt( element.getAttribute( 'data-show_effect' ), 10 );
				// NaN this can works perfect with jQuery show function to display css animations
				var dt = parseInt( element.getAttribute( 'data-show_effect' ) );

				showElements( [ element ], dt );
			} catch ( error ) {
				console.warn( 'Group display fallback triggered', error );
				element.style.display = 'block';
			}

			// animations
			var animateclass = element.getAttribute( 'data-an_type' );
			var an_time = element.classList.contains( 'ht_ctc_entry_animation' ) ?
				1200 :
				120;

			setTimeout( function runGroupAnimation () {
				element.classList.add( 'ht_ctc_animation', animateclass );
			}, an_time );

			// cta hover effects
			document.querySelectorAll( '.ht-ctc-group' )
				.forEach( ( el ) => {
					el.addEventListener( 'mouseenter', function showGroupHoverCta () {
						showElements( document.querySelectorAll( '.ht-ctc-group .ht-ctc-cta-hover' ), 220 );
					} );
					el.addEventListener( 'mouseleave', function hideGroupHoverCta () {
						hideElements( document.querySelectorAll( '.ht-ctc-group .ht-ctc-cta-hover' ), 100 );
					} );
				} );
		}

		// analytics
		function group_analytics ( values ) {

			var id = values.getAttribute( 'data-group_id' );

			// Google Analytics
			var ga_category = 'Click to Chat for WhatsApp';
			var ga_action = 'group: ' + id;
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
						return_type: 'group',
						ID: id,
						Title: post_title,
						URL: url,
					} );
				}
			}
		}
	}

	// ready
	if ( document.readyState !== 'loading' ) {
		handleGroupReady();
	} else {
		document.addEventListener( 'DOMContentLoaded', handleGroupReady );
	}

	// jQuery is used only for the show/hide effect, null if it is not loaded.
} )( typeof jQuery === 'function' ? jQuery : null );
