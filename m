Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949064;
	b=Au/mp6FMGMNxg+Cqp3zpIi2rFavL+qeb0l7zysbr3JzSNZ8zito9swowq0WxwbGH1/+4
	 mn4xqctulU7iZuhgOgXsBolsjS0fuJXoBbUxWEUnEbS73w9MPml0DoBKHhK5dQq5Llpi2
	 5Af7jUXh8Qdiu8xtXIuARJwMOxIC6HfvlovPoe9FMZl/5DL8oyhpQf5ZKJDHX/L1ub6oC
	 NMCtRvNBeunDbNCciDasg13OE06LDB0VMgv8NJDu4YuRsd+SMVu4iZowfPRZSVGbglTf7
	 SH2wuRDs5voxrh9xVQj+NgxdBUASLA0MN4WcI5a61g/r+FUHh8welLLuK5toQ6Tht4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1i93gkgjYauju1qeP9FhzEnfw1h986/uG55JWVf/F7o=;
	b=5ctq2VVJa2NdUj+my1tD91KfO6dcpb2czxviB3IiNHRJVBQBlLkooLd44XldRQQxZFZ+
	 Rg+sL53QKmfrJg6tgjRGs2y5SSgXeQzBbbgzlH6HpnF/IuV+rxXqoFTi8nKDMktu2RVCQ
	 BrbhS2ojHLFspl6PIGNJv5VANY9vSrv/nYZ/ykzfc2vscFCwe9PwlI8+kj/mOSTFtE3Qv
	 RKQnek36yom/sWGrUxuzmxxOAEncJNXhbztShg84uil7pcm/xfKjlDBwLvcKBCOs/0KHc
	 2JI9ZXgXe5ET1d3ezLNphtMbHMYn+lSbDWPXsIht9zytUuvyPu/VauLn3qbbRfJme9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyX2h7dB;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614E6606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 00:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614E6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyX2h7dB
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so190005e87.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949062; x=1797553862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1i93gkgjYauju1qeP9FhzEnfw1h986/uG55JWVf/F7o=;
        b=DyX2h7dBv0kaqcDxwlld5aeTW7vR5GcNzXD7t5AJp0wysP16LWs8IRnPIuWm7BoKbN
         wgje+u84182g1xLmHvDbwE4NKwHCDJPDjUIdXnmqNDUZr0WA8gFFFyyvImWYR+Zgw7v6
         bHrleWtRn0bIFJx0K+n+1B4WbEVYpgG/7zGJey01hFplVkcX1DCb9C43uVeiU1/dKYVW
         NRTpYBnvxl5RcXGoD1CvNt7LL2j57sW92AfGHoXEDuJaVplbaDMEQPV4rzp8UImr8FaH
         n1c24RtUktR5GS3odbYs/KorwnrugaeR4U9zdmWW+M6y4vSezwaEjNdemiXQzXqpsK9R
         ZGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949062; x=1797553862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1i93gkgjYauju1qeP9FhzEnfw1h986/uG55JWVf/F7o=;
        b=26Ie+ZFhrfbZFAVNb9w2XpfnsOBjIT6qHsqhCmdN2HN4iKwp3/3m4IL+Oa+sKm/zGY
         E9PIiFtGqJxtSf/oPVFZJEyWmLZImScdBmEX+wYfXnLPk1lk6MaLZ9a3sS50/vJFPhA4
         qiSqn3o884HVYRDOItoCsclvZDi/ubzFFvNqpxSxlfGuH0gWEKdX4yhMFhhPPRIcVkbt
         Tlmws1JgNIwzE8B5HsmDhnrtpbxsmoh/wtl9Dw0dBZgTNEZuBq03+JxdhhoqB8C4tHyo
         /pSLCDjD4RjOb+ALVo5HybNsLb7j5SaWEC7KZb/aTpHmglmuUuXm7l6b9r3Yq73K6+iP
         pPiA==
X-Forwarded-Encrypted: i=1; AL+hErG2ij2nV6SyyZZ2tJzoQqfdJF0pWTTMrjytIA2Ju7e7U8VyeDBXSAsfx2DjBXMAtt+gThaHS8ahI0Hz+Mj0@vger.kernel.org
X-Gm-Message-State: AB4q+uGTovU7RTc0RD9nBglAt+Au6syz7hn0Nfwb4ga4kwtuOCTyNfzS
	22xthwXGcvTkr8ruHN8anwNzuZQPqsliJTlLgueKqyrEFYrLGuGaZT0N
X-Gm-Gg: AZFdTZepdC2SiSgz8o4VAXuM1+YXlTRKafgLV+NzNnZhj+eHVeUYymatbvqtOES9kpE
	pM7oZ9oLhcRGG8NTetwqo5wfJ+E3sHeYWVHbB76c4C52MaRUJVELo+hz9B+1H97NPkE8pXVFK7M
	ZCBy2qHdBbD5UYyOttLtWlzAPhCIVENccBOeVTTAnWxkoa3hN2jfDEbQ4fWb0DBMw64zTFJiBNd
	zpuhrY/8RtdwGDvgD82CKje63/wSfCIjLU57XW8lqSC/8mT/fmjiVQDU+mqOPuu3qta+Ag37OBE
	JvbiWcPEj7XnChRGv27biaBpVwJSxcxazkoowTMLvBi0yQgdcvS8pXneJn6948BlrtCW7wu9fqY
	h4AQKF5qVro9RAD6XnlQ22bQrzy5jWJYpv/FAie8HQR2saJwhqM8BbnAL/Y0tweBzSYasKgmBkJ
	IMjST+xlv+y8wBU4Evzb3pKEQIdGwO0qFHHZ+xat/YX3iZ//jK7vNt1pFLhk/uRb+m8WIf3Otfp
	cqSUi/tyfiFRUAr6XxX6AGo0Jy7Az4bwPBS0SOP5ho+tHOoXDLJ1CKwxr0G0ovQlwWP7cCBQosd
	XCfXRekIhrA6nK4JA4GBTTfmfI3jw/V3GkyUo22//g2cZJcKRFLceyVyhFg0WZYyhSIXso+5czq
	SoBj3nTwl8VK7WCwBTNG7Akq3YFZLV9XPAUgTVodBP/HQbqgvt8hcJVhivldTyeNKCSjGHaevhD
	Hxs0B1egNyuLpx+n4YDzQSkLurIaIsljMq
X-Received: by 2002:ac2:568b:0:b0:5c3:3aba:ef1f with SMTP id 2adb3069b0e04-5c5055a7119mr138437e87.48.1796949062208;
        Thu, 10 Dec 2026 16:31:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a674e1sm199148e87.81.2026.12.10.16.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:31:01 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: qcom_smbx: APSD reruns keep the charger type detection from finishing
Date: Fri, 11 Dec 2026 02:30:57 +0200
Message-ID: <20261211003057.668785-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

On a PM660 (Xiaomi Mi 9 SE, SDM712) connected to a PC, qcom_smbx can
rerun APSD every 1.3 s indefinitely: usb_type returns -EAGAIN and the
input current limit is never set from the charger type.

When smb_status_change_work() finds APSD not done (three reads 100 ms
apart), it sets APSD_RERUN_BIT and schedules itself again a second
later, rerunning each time. A rerun starts the detection over, and on a
PC port the detection takes about 1.4 s, longer than the 1.3 s between
two reruns. So once the work runs while a detection is under way, the
detection never finishes. I logged one rerun every 1.34 s with
APSD_STATUS at 0x00, and usb_type still returned -EAGAIN 20 minutes
after boot.

I hit it while testing David's PM660 Type-C RFC [1]. TCPM's port reset
at registration opens CC for about a second, the PM660 starts its
detection over when CC comes back (APSD_START_ON_CC is set here), and
in my setup the charger probed in that window: it takes the Type-C
port's power supply as its supplier, so it probes after the port. Any
run of the status work during a detection should do the same.

Rerunning APSD only once per plug-in (a flag cleared when the work
finds USB offline), and after that only waiting for it, fixed it here:
the detection finished 1.4 s after the single rerun, with SDP and
500 mA.

The kernel was not vanilla: 7.3.7 from the sdm670-mainline tree with
David's RFC, my board DT and local qcom_smbx changes, tainted only by
the separately built Type-C module. The status work is unchanged in
power-supply for-next.

[1] https://lore.kernel.org/all/20260926-typec-v1-0-31adc19f32c6@ixit.cz/

Thanks,
Andrey
