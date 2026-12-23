Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010390;
	b=Xwt5PA8wX9m8UeyYBipEfKyYwNyVXfIjTnrjf08V/jMygAIcYH9CTe/GNQS9BHvODhGc
	 xA/49Mc9OkgRMH466t5O/I4N758vlsjZptw45isL+xlxU/VEhzWHhDvWK0aQ1Z2CU+NLP
	 bV2HZYeveqAoZamyFOOAfnBRDyO11hKDdjyxXNJMnL2YlHHyRc/WBin0dZOVjZs8+z0PP
	 M639z8pkYlOlENodj8SJeBYFfh6bTZoPHKO4NrIne3krQasPaubVVkFZAr1zXV3JaZD0/
	 xpkmJSC4cu6GsHRglbNsKafIrzqMB7ZEogmlKcnX6ckBSSYQzLNHCqNB+2JE2bMj0RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
	b=Q9elbOnl8wuMKVF3P6C3O4hAcO8tZ4UvsyHv6/OFSi26tBzgVsAee7IQ8ljVlO8TY+2C
	 dTMfuu3nTUmXpLGG8TyH3NiyM0X4n0DEDShNqEHXInfT8pKitj5f8piRYAuKBFZkQK9pF
	 JSGJTDC4nUeb7pemnAlImUdzsqcJ0L4N25ivwG4b7dqpdWJ39KelIQ38D0ceAIBgssMSo
	 OuxDTF0PPYUPD9+NdbahFQuqdxUgFOb7ZrELTPBSeXSAYc+346hCR9Nw9MnJGNFwnXPW6
	 QpQ0Na5D6w3FM5MuSFa3ICExGbKpBGrHwpbsgGPnxmzL6ZpMrfVEAE9cyY8baipb+fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB77606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DB77606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1912219a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:19:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010388; cv=none;
        d=google.com; s=arc-20260327;
        b=Uk2ZxLE28HN+yPm6V0347wzR47iuwbinl266IbsLtu/LlvJBuKcqUdHQ9zKZ00HPiN
         btu7151AzDBm+kGK75hgg2SH4DQVmMxWr3Eg5ZJZqDBGEjFDdAXq8zrukNfwp0nVmasP
         nO4ynnLVenMs0c2s8tdKR5bNpdlGxuprCgT/hUiEt0z9SoprNaNAwP4sEbcJQRRC08xL
         fwt0aMy1ygFV7gmBNQmjAhbABq8cDpM2HV8tn8bWm9JUAf+nJw9MQEekdwrm8+IVjRWG
         +cFy+19Z8IH13ltCQnDT87oKUuK4rwU9tiuGivQG94DH6vBg/hnU4zFJBTNj3pEWtWZS
         UNcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        fh=DA1dtrNt+OtQxntEvOLbRJp/CuVQE5q6E2EZv6KYUl8=;
        b=fSSkoLR+KAwpxL2yIP8uaOyRvNetAqb/X7LW7bsBhiXeMc2toinRHEqGJgNthtO6fw
         Q+pvhmp8nfL4iSJA8VY6nhPbC9bEJN0ZFPu+ClGkgqBDDFIcY2TW6uJdhI2D/NGOZH1D
         tCYP1lLexVdZC3A8TreYtqzXROeUSF3yJMSa0LitINbl0q5GCC/oQ1mOa7+czhXuBP4I
         Ml8Ip0Ri0NX0B47IODnGDgSxC51E2MxKBfKehYIYPX/nWg0oqfnVDwonByBijRazc+ih
         bRLfhhLMou3GsAMw0BthfWbD1v1yUj1P8zZ2zkvWn0+xX01L5Wl5OtWCBl0nzfNaMoQZ
         R6tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010388; x=1798615188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=dqWRV2RxMXbqt7UcSZQ+Z5kt6YMpYMf0S3ro/aXbaapbbDLjVb5d6rLRkY+gynMLYg
         CPlyP7EJQyCxIb7AIidP/iKe6ptDmrpO4XByibJTfGC6uWDCv8hEwz+Kf4ktPEpaJD5r
         j5XMzjfUyVO+7OZGzbyCunbyJWIgyUsxi9hkiS0GN8znGFI4dAeliA4+6cY0VxBVLRQJ
         hBAPdHq8vWr/5N1jM7Ti5zBS3VSPcyGPdga+kW0j1/fEYpATaGpr6ahcw71FgXNmbUWY
         DvXvjDMjX3s95k6IDsgwg5LrDzvqQSpI1dJtr0mXtPIcZgI0ctZfg5JVCCiVinUAultw
         gnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010388; x=1798615188;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=l17Ns4VfOneOrOzHfCrxqQeLnlzYGJw/tAfSAc9BPq+h+NavCjYin61zShUqvH4ezt
         QID6NfCWNTFMrWb0/cxCYgx4wAOjp/nIHyOT9W1/KD75HZLSAW2PSuz2XVCf7HK6JBHV
         7/xOCBQ2BmaTrHOqIEbPz+PItQKRlvP/0TRXrF48EWJBQwsA+gn08blri4GJfL3pr5C2
         AuGMU1cxn4C1v8eDNSSrzj24n2HEGf1/9JT7N3lpzoIGv1ER0acRYh7iry5al0c4X3tq
         jyVC/gvJyZeEWeQkCptYwTOZW9/JPzI24Wx2PN7QC3w6fIJzWJBsmmQFaY9cMMQLesQQ
         /OpA==
X-Forwarded-Encrypted: i=1; AL+hErGnI6MZzdm3Fa3notlHWuskPqtvuhDsLsoqr9XHLjmxHxeLFxrOO6FBHbUUGRB64QUs20Y51/erfvMoxrql@vger.kernel.org
X-Gm-Message-State: AB4q+uHq7R/IBHDdUKvyr3ZxqrFuMR1oB9d7vRUZymgU3E2n3cTNr7NX
	Usr+wEeCgFFuuw8NPYZS+fR8014bh5XI9hTfg8n7ee5y+ux2kgx56r2wQ2kz+Nhxfacf6RVqaYl
	keq9fqI9JgFr2TRXaGyQMYouK3XQh6ag=
X-Gm-Gg: AZFdTZcy6wWrhFtxO+89VVzomTKmmv28jXGQqAiTgHiFB1OUgEoDJHLx5ahe+2x54HT
	zcOQ0QLPvY4CwkJldluxq4JtUk74Dhc9PyaDBZayMSh6VwJB3nUc0y6SxjaUKrTc11yuCoAvDl0
	cSXz53NumAasWj0ZPKlcs8oPkQYA8dKUlZbFk3z5ENofVIY8hJQ+rI6fz/yYqsLkxTRf6C7Zmme
	UEt0mwSMM7lolcnciwp3YE5MLlJxKi1/8Inq41gvSE6jKYtcrgYHEqUpvr6JUN/O9HzUeRlb5+6
	4OuEotfxILcNy8pZz5T3avHFX+AHfkpq7Zrmqy4P2yYF5SIfiXErt64GoJVoL1qi+dowM9bhTIv
	TqMJ3gHH+Npf7zqlKphFrvRkN2JZHrFPdZNQ8sSJVlv+zmS4ZzcCMek1EweevLlmSGDcsQeusQA
	rVVBaDnvVsDgkiTZkxNLLnseLYzP8FY8MR0+7xjEf9rT++JQS3bqVY9ErJ/SMHKugpBUhmeDHQt
	1lyIzeyoycw3BOvc2uYSeqbfJCVhsRf7zHFB5nXcqM6RBzfCPG1zx5swPX/rigcovIz7Wbmhu5n
	UfRiaQ==
X-Received: by 2002:a05:6402:c709:20b0:6d1:acb4:fb95 with SMTP id
 4fb4d7f45d1cf-6d300c1a874mr1934998a12.45.1798010387559; Tue, 22 Dec 2026
 23:19:47 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:19:35 +0100
X-Gm-Features: Aa3M54rjyepaoxQl4sGHXwuDgI-8iMJPvBVI2AX9DaIkyIE_W-vy6gvQ_7qhT_E
Message-ID: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
Subject: [PATCH v2 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

v2 was prepared with the help of an AI coding assistant; the submitter
reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
