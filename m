Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570846;
	b=wsL0ucGfNr6TYs2pASQgIoaEx0Y/d07EgrfpMONHSfkX1j7ZAxf1JnIcRlmGlBFuzUFy
	 Ld6ADAaZIJ5oWC+Dd/tnsOC+6E56EgwyYpxQoEVCVnSzXP5QpcCtIz8C+pWafuiS4qNVy
	 yg5PqsTD1e8xerZ4vbqHRC2GwQ7L5GpesKbEv5634ryCrh+d+0Y+hBiP23tFqqETh864i
	 ZUL2WaYwFuPnLOfdK/XSotAwzlb9Ox8bar1epCOviFNOf/gy8MMX05SAwXgYaTjXPkpkc
	 lLS3AVtXwYFIUw9gXuNGxQXNXUF79llVd6MIEdGz1yZ7M4fmSgM3J0i/QPrtsJAjC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 From:To:Cc:Subject:In-Reply-To:References;
	bh=50xMEk1C5lrTqAw+0AheF4TZ/PxNumRbjrpYXs97L7A=;
	b=WnCfNULde4PA4hIlG6yrWxTlHLQChfxYuAQjU1SrIUedvlLk5JNUGAX1vt/RO8HQG/MI
	 P94u7eCz/Nd3gA3PHiowRWnO92e+2TtL6Rp3kJn0jrU1O/O9StW2Ex9F4IlhefgeiByMS
	 ok7tq8pWTLEeu5slKFh45ZlQPRI75lRYSixhP9XplGpyBU2tA89c4bXuw96aaYLZ1UeNf
	 7s4DEoesaqJzdXITiZgNIOe5LBspl0Oir66fzBZa7IF0ydSbyd36ttEUS7AmA5ZpvVdxM
	 PRpgOZPY97Ubza5/3Xyw2Ih1EzZnba6rg3UbTphbjLWny12YF4TR2TjnOWkQN/O/vlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rytTA/zJ";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61AB606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61AB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rytTA/zJ
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso1773038a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 21:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797570844; x=1798175644; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50xMEk1C5lrTqAw+0AheF4TZ/PxNumRbjrpYXs97L7A=;
        b=rytTA/zJI5SGF3r7bHjld+Ob7mcDxfm1fBpMOjd6NJ7VQ9Ys0g8bhANzCbdwmqXXjX
         +XjM6nE9xXsklZWlav8lfMbHuQYS1vn4Q4rDgO4d7jj8giBNnY8XwL8M9xvMZd7XQYpF
         n6s/J+EclHQZWboiaYVOjJvs/oXck40FpnxmOeHxmgIyARrKzFpeiv8VdQQjUAzjChVZ
         Y4UC5cBEzdVW/B0CK2C6VzAnM24Wo4SKYkNm84y1ug2X8uVXIprrMllsmA0dciVd+5jA
         ayhOEnvxUA47/c7x/9Q7naKJg2lJ37jQaJEqw94r3ATcHiqwInaHQ1DjXOAd1hm0R8qg
         6gNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570844; x=1798175644;
        h=references:in-reply-to:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50xMEk1C5lrTqAw+0AheF4TZ/PxNumRbjrpYXs97L7A=;
        b=OmGb4zhSh9QL5PM4di0TahXWaKys0TZAPasf2xnUnhxhB5avtGh+YPreQbcBZLjBSR
         eXzi4a/MMRwsxzC2wsEe6IEUKCRbD40B+F/n4urSjsQZ3kV7h65K06T3UquRvWZnKg+k
         wwVKKzElAGPLoPTwLz8dbssBN+uAsUZ7fpbVkIg723sbYA3xF7grZ4/mpUGb9aeBgJJL
         xduLktn3xVMzlnbeJo/nPLWfPmOUKSCCl8XoaW7/oL3P8gsxsuB2sgrrB1YsrVtjLmNI
         NDnXxE18v63Qe3SnVRizl/V8m+LrJkg2R0/RMGVtLj8I170XMYop/636DoXJX0iWfJPZ
         nkaw==
X-Forwarded-Encrypted: i=1; AL+hErGTKtQWBQbFnZKXRQv2RTsmZWwXX1qmk0pkStCD9T7jDKAHfmeVaP0Fc9R67sVsbWovhKtlNCVh+gOP5/Tk@vger.kernel.org
X-Gm-Message-State: AB4q+uGX/cA5Vu7EAOIEHg4N4bnsH0H/srmwSFa99EL9xCjcl4qZKGAV
	2JAHPQ7bYIQw/0sEl/qU1X2qdfh8pxDwkfQ3m3rVrBYxeKtQCAiQUrOP
X-Gm-Gg: AZFdTZdj4zN5Pt39A+rCCxn5s0qdx/l+eENLC0Zb/peENMbonlDLK1LHzOTrkN9HL9L
	fpeJzM+877H0gHPB4u2X/JSumPeWFJVoh8afYpeUyh5v8UQoBDHSyn31lLfRjWH+dZTmOPGlhFV
	Re/pAKUXNcf3DkL4DxOilT49Sw321xNDfDKJgIcOSTnzpPHrYkgdhEehwx5Z6YjAEb3Rpuv6NvD
	0ZCjZfZ/6BrQLiGNR5dakESpovpb8vOUndPdJiW+/F/JWjK/RJG/zuia5yAuFgFn04I5oe8Ma12
	g85sDGLhYVZYUsm6y8uFc5jCs822mQSxrmFkIV6Wrb0nruMqqaw8bnLbl+v1YK2yhHxr7JKFqFv
	NMyjuFND+BZ6Vfw9ZeGEhOdJtk2K/tH3Jcu+e7TcxJ0dUDPPQSYNMHcYX74mTUh8V8IvKfLcgT/
	V6L5U0qOryq0+FTOK8MtGhlmxYe8fYYhgEkU/wWIwV8kyShQa/3R6qokpXbFeZ+K3Cg3Dh5dlSQ
	FKQNH8sJvdFEMmm9XsrwPGoVOWt4ZLtYsWjyesivBGZLgTnIJSEraXQQTlSD3Ywz0W5StwfjFMJ
	p53neOCNSq3CgkOg1ATA8geLXxj5I/DB1+uThtYJAdGaAiPMu6TQdwltuvtcuPxoin3d8yBmiE6
	rVf09jS0=
X-Received: by 2002:a05:6402:2346:b0:6bb:1516:8738 with SMTP id 4fb4d7f45d1cf-6cb3557d81dmr2543571a12.43.1797570843944;
        Thu, 17 Dec 2026 21:14:03 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3587636a12.31.2026.12.17.21.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:14:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:13:57 +0500
Message-ID: <179757083785.32226.793999971765487776@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
In-Reply-To: <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <b187b1d1-abc0-421a-a96e-4625deef782c@linaro.org>

> Does the unpatched driver show
>
> "unexpected snk status 00"

Yes. I unplugged the charger from the hub three times and saw the
warning each time on my Xiaomi Pad 6. I used the 7.3.8 driver with
only IRQ logging added.

I removed debouncing_cc and the delayed work as you suggested.
With that change on top of v2 and my Hard Reset and wakeup series,
the tablet powered the hub both times I unplugged the charger.

Thanks, the register dump helped narrow this down. I got the same
readings on all three attempts with the stock driver.

  debouncing_cc=0 SNK_STATUS=00 SRC_STATUS=00 STATE_MACHINE_STATUS=01
  SM_STATUS=19 MISC_STATUS=83 LEGACY_CABLE_STATUS=04

TYPEC_DEBOUNCE_DONE was clear each time, but get_cc() still read
SNK_STATUS as zero and reported default Rp. On the failed attempt
the last "Debounce cc complete" was 8.8 seconds earlier.

The first two times TCPM saw Rp in SNK_READY, then handled VBUS loss and
resumed toggling. The third time it handled VBUS loss first and saw
Rp in SNK_UNATTACHED. By the time Rd appeared 319 ms later, TCPM
was stuck in SNK_DEBOUNCED waiting for VBUS.

> Do you have a protocol analyser ?

No, just the register dumps and the TCPM log.
