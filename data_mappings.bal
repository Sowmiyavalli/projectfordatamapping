function transformed(Input input) returns Output => {
    fullName: input.user.firstName + " " + input.user.lastName,
    contactDetails: {
        email: input.user.email,
        primaryPhone: input.user.phoneNumbers.length() > 0 ? input.user.phoneNumbers[0] : ""
    },
    location: {
        city: input.user.address.city,
        state: input.user.address.state,
        zipCode: input.user.address.postalCode.toString()
    },
    accountInfo: {
        accountNumber: input.account.accountNumber,
        balance: input.account.balance
    },
    transactionDate: input.account.lastTransaction
};