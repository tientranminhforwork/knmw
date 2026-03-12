/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */


document.querySelectorAll('#follow-btn a').forEach(follow => {
    follow.addEventListener('click', () => {
        const userId = follow.closest('.btn').getAttribute('id');
        const isCurrentlyFollowing = follow.classList.contains('liked3');

        // Optimistically update UI
        follow.classList.toggle('liked3');
        const likedByElements = document.querySelectorAll('#follow-btn a');
        likedByElements.forEach(likedByElement => {
            likedByElement.textContent = isCurrentlyFollowing ? 'Follow' : 'Followed';
        });

        const url = isCurrentlyFollowing
            ? '/knmw/unAddFollow?userId=' + userId
            : '/knmw/addFollow?userId=' + userId;

        fetch(url, {})
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to update follow status');
                    }
                })
                .catch(error => {
                    console.error(error);
                    // Revert UI if request fails
                    follow.classList.toggle('liked3');
                    likedByElements.forEach(likedByElement => {
                        likedByElement.textContent = isCurrentlyFollowing ? 'Followed' : 'Follow';
                    });
                });
    });
});

document.querySelectorAll('#my-profile-picture').forEach(AllProfile => {
    AllProfile.addEventListener('click', () => {
        document.querySelector('.profile-popup').style.display = 'flex'
    })
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelector('.profile-popup').style.display = 'none'
    })
});

document.querySelectorAll('.liked-by-by').forEach(liked => {
    liked.addEventListener('click', () => {
        const postId = liked.closest('.liked-by-by').getAttribute('id')
        
//        fetch('/Project/get-liked?postId=' + postId, {
//
//        })
        document.querySelector('.like-popup#a'+postId).style.display = 'flex'

    })
    
});

document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelectorAll('.like-popup').forEach(All => {All.style.display = 'none'})
    })
});


document.querySelectorAll('.interaction-buttons span:first-child i').forEach(liked => {
    liked.addEventListener('click', () => {
        const postId = liked.closest('.interaction-buttons').getAttribute('id');
        const likedByElements = document.querySelectorAll('#liked-by-' + postId + ' p b');
        const isCurrentlyLiked = liked.classList.contains('liked');

        // Optimistically update UI
        liked.classList.toggle('liked');
        likedByElements.forEach(likedByElement => {
            const currentLikes = parseInt(likedByElement.textContent);
            likedByElement.textContent = currentLikes + (isCurrentlyLiked ? -1 : 1);
        });

        const url = isCurrentlyLiked
            ? '/knmw/unAddLike?postId=' + postId
            : '/knmw/addLike?postId=' + postId;

        fetch(url, {})
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to update like status');
                    }
                })
                .catch(error => {
                    console.error(error);
                    // Revert UI if request fails
                    liked.classList.toggle('liked');
                    likedByElements.forEach(likedByElement => {
                        const currentLikes = parseInt(likedByElement.textContent);
                        likedByElement.textContent = currentLikes + (isCurrentlyLiked ? 1 : -1);
                    });
                });
    });
});

document.querySelectorAll('.bookmark span i').forEach(liked2 => {
    liked2.addEventListener('click', () => {
        const postId = liked2.closest('.bookmark').getAttribute('id');
        const isCurrentlyBookmarked = liked2.classList.contains('liked2');

        // Optimistically update UI
        liked2.classList.toggle('liked2');

        const url = isCurrentlyBookmarked
            ? '/knmw/unAddBookmark?postId=' + postId
            : '/knmw/addBookmark?postId=' + postId;

        fetch(url, {})
                .then(response => {
                    if (!response.ok) {
                        throw new Error('Failed to update bookmark status');
                    }
                })
                .catch(error => {
                    console.error(error);
                    // Revert UI if request fails
                    liked2.classList.toggle('liked2');
                });
    });
});
//profile-sub
document.querySelectorAll('.close').forEach(AllCloser => {
    AllCloser.addEventListener('click', () => {
        document.querySelectorAll('.profile-popup').forEach(All => {All.style.display = 'none'})
    })
});
document.querySelectorAll('.profile-photo').forEach(AllProfile => {
    const userId = AllProfile.closest('.profile-photo').getAttribute('id')
    AllProfile.addEventListener('click', () => {
        document.querySelector('.profile-popup#a'+userId).style.display = 'flex'
    })
});


