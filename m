Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969962;
	b=XYtXyxtVo4H/yFCOvkAZX7A9ws79s2PzUDtO1YlZrC4LYNoR+e7laBi+FdZ84b6NsthM
	 N+wu8bdiBZC41eBAMWosgEgsZy2F8NPpX2MkScU6vas620ocMYLaZ3w1609vUrL2hfdWW
	 bKf9456XhkWsRyZr2DHjhQRfoHL0ZVhKrXapkYbfwXXExFGOClZ/+k2uP6NfjYggbJ+gg
	 Dnuzsb1HNBm8CdDpywOZfljtmEM8u9L8k4dTLvRj3rFpm6SzbWuXz7vHMbxEIbDhspDDS
	 agpA1RARMA5hjRnys+98glusThhTTlLDVv+nkQl8AytS7Cbe37OtDri0mFDtImhZL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jyt0T6wB5WewyWnhZq6LVx9xpqJ4ocwNZnKU2URdDjY=;
	b=UJHUadBdsi6CXXs1DD7RPi6rZwk/tRH8IZ0xWWh9FJ6YpV1JOfr81Qz/X9m6Fkou47nI
	 0f6MEyki72lYionnVhlNtUuikzzgMDWPFiP9/Zeeo0a9nwzPNZ378cqLTgf43bHm1LZm+
	 kJIQAEBMUCUnrq7I/iyFwdhra2k5/jNYpeFMhDy15qGjypZlO7ItOKfIndEIq5TkE9kOZ
	 HOcAX1r11Mv/SX8N4U/VryXUUKLY0gBbB4qn0MRJ1oz1Kqkjh/NKtOxi4s2pbMSwVOIiy
	 7sMWhUzRjutvt8dORpotjKKYWcXE0prJCnNTku6I6mIBmjTnNwcWxyzuBd5P9HzHGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCEjNgXA;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90322606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 16:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90322606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UCEjNgXA
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6798eb0d190so7660481d50.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 08:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969961; x=1796574761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jyt0T6wB5WewyWnhZq6LVx9xpqJ4ocwNZnKU2URdDjY=;
        b=UCEjNgXAw3MJugH9EtF2OAXFsmkqbUMBF1mP+Dj/hK1pXg01b/dEVQvSdkbrJ8B+M2
         zlaQCA+z+uZSRovgoMsxf9z76v6wIDt8qWHQsrszNnFiVTQ/boObEcmK/G7TYk9vKKpa
         l+GAuqZYB0gnOEnWwXAL/GvyXUXhhWQJTafUfh++rXuJRH6hlUSLzyR/F4uj4t21CZkf
         VlGYYlVCLJgBz5puU+S5ZyB0rrnVanet9TfWZiaTcH4u/zlY+4/Z+SAGbrDopyAMeKgE
         CpsOTWUYey6t8rPHmYD8FdjhYbnMz9d6gp34w5FEA8Hk0TsL9m5sr/MV+CdBUdes4xqL
         bAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969961; x=1796574761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jyt0T6wB5WewyWnhZq6LVx9xpqJ4ocwNZnKU2URdDjY=;
        b=KT/jAYJB42qN9Ok2A/u59mra2TGGJNZ6McCzIyFDqByPJy8MJsAqrV/myw3rhS650c
         5HIJWKV0YoqyrXIvOt6Yme3l05nfJKR1C3lrpIVGNEfkj7ABYJjZUOFLIllyidkcSZnN
         GgIdkAB+rOscQhDsLaAm9Z60LjwPLIydYx0mZSXyQBfVZ99djqaQLqdZTm3JFv4DkwrM
         zua+YdLb+iXzXT6EzF71i3o8KNKyJbLY9crI4wv9w1Do1+hks5F5w+aEEKGn6+lYOEdK
         fSMw5qDpZoMkZ8G/P+WeiVYcng2bAJx9MsodGZ1eBar2eoBOqtBZYcFc2tSKhG+a0h3X
         siGA==
X-Forwarded-Encrypted: i=1; AL+hErHekAWOHCMj1xYkyXcPIQCLZPI2ISZYZplriHcAwKWN9ilvf38lLp44rtCAsrWYZRGM2V0X+11x6N/GcXqc@vger.kernel.org
X-Gm-Message-State: APuU4Z9rcRy1wNHobzQVw953Z6AOKbACeaM4IYBmJJ6fL/JHNRiHmndF
	U5ERIHLvwBRDWEu5SFXqJev3wHbZo+bCdmMpaHgtcbXSsjtJLs/icWqFCpdaNqfWD++huw==
X-Gm-Gg: AZFdTZeHIwAKTq/gfKLGmu8VRbx+m1REgZEk4LAc5q0zEPQNGwTIcxXZlhxwfDwwfRa
	2zwSpMkZO7wHeMNjBdNm9rnLKPaZ+5QAjKp1banS7RMGmxhyggETOwBdocSXBH63xhpReXOJxVt
	wiRbRfCUGOR8EiLmAsORu5xvVQ0is0Gd+Y8YrHiblWmL5KnamfUa2MD6fm8YawBI6dCWrBoFEHR
	VJd3MmJVdLwF4m4f2cN7TiAHFUtoA+AT/IC184jG4dTef1ao6s0uy2sIidCl4Rcsdgo4+txG56f
	f8H6YUJmOSwR+B2llPggAzNwIsZgWQozpQ0R8LA5a9/nDw8EGsE41cclFZ5C3aXixb+bnVRir8M
	ubVPpWj0J0PadlV/audjuISson8OwCfozRIvHx/m6Dtby0HtHdYDH/VfQJMcE1LhJXsVCLuoqTh
	45jNIwvuU+PAnk/LeVAfV7PRkd6LEI+/9TA3F9OxtSYvbO9LA+2rdzY+inR5vzqKm0dre0Nl/ML
	r8nGzUbLGBWrk3z2GjiN3Gakgj243rlOZzxnn9hEetwTCd3KQd5yZUOg+BeQrz3hhlP6LZttLC6
	+9zQFi+95qQsYcSp1tMQg1MBECBVBqt7V1pNIGMtQQbSMW6xCsqvku3aSZRVJc3MSQrprqGugFd
	KgibLBcGprcqQVd2jdmwcIxYGctuAqpueVX4IABCkcTCJiNDQ
X-Received: by 2002:a05:690e:bca:b0:67c:7317:de93 with SMTP id 956f58d0204a3-67df447e7f4mr12689874d50.91.1795969961574;
        Sun, 29 Nov 2026 08:32:41 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm13931288d50.10.2026.11.29.08.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:32:41 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [NOTE] usb: dwc3: qcom: .shutdown = dwc3_qcom_remove double-remove hazard on guest unbind during shutdown
Date: Sun, 29 Nov 2026 11:32:38 -0500
Message-ID: <20261129163238.328412-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026112907-slush-much-3aa2@gregkh>
References: <2026112907-slush-much-3aa2@gregkh>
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

Understood, thanks. I will bring it up with the driver if it is ever
submitted.

Felipe
