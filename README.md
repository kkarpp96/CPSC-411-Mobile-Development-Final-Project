# CPSC-411-Mobile-Development-Final-Project
This is a simple IOS app that utilized calls from the IGDB (Internet Game Database) API to present a variety of video games to the user.

## Members
This app was entirely developed by Kay Karpp (Solo).

## Features
* Five different SwiftUI Views:  
  + BrowseView  
    ![BrowseView](Screenshots/BrowseView.png)  
  + FavoritesView  
    ![FavoritesView](Screenshots/FavoritesView.png)  
  + GameCardView  
    ![GameCardView](Screenshots/GameCardView.png)  
  + SearchView  
    ![SearchView](Screenshots/SearchView.png)  
  + SettingsView  
    ![SettingsView](Screenshots/SettingsView.png)
* IGDB API Integration
* A Variety of SwiftUI Elements for User Interaction
* Persistent Favorites List Storage
* Game Lists Sorted by Popularity and Genre

## API Information
This app uses the [IGDB API](https://api-docs.igdb.com/)

## Setup Instructions
To properly use this app, you will need to obtain your own client ID and access token from the IGDB API. To accomplish this, you must follow the instructions on [IGDB's setup guide](https://api-docs.igdb.com/#account-creation) by creating a Twitch account and activating the developer dashboard. After you obtain the key and the access token from a POST request detailed on the website, you will need to add a Config.xcconfig files to the project directory after cloning the repository. Then, paste both keys after "IGDB_CLIENT_ID = " and "IGDB_ACCESS_TOKEN" and add both to the project directory in Xcode's project settings. From there, build the project and run.

## Limitations
* API calls are a little messy because I did not implement a loading view
* Visual designs and animations are not ideal
* Code could have been modularized and reused better
