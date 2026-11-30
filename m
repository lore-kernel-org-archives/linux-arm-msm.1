Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052126;
	b=Hv5hbFj9Stm5n3c+7AbLDsuTTQRbm/QotExGtV50ws2ICUEDGKTUPRalrOj32KrEGed5
	 UjOIwOGhVlkG7o/6/f/ITLJsREVBnuZ0v/a+YJZo4uwBmvMvlPBBLfPzHbkkKV+GVvp6K
	 l6YHttcRLaU+m+QUvZdRCjskVkeCYjcyTbF/KCesuigcXEoSYsnEqINiaxOB+74lde3f9
	 cnRMSznHava+nTi0a+1kDigRtI/fCoheBpp/hjq/g9PaujNsXYiJGsRTaQWdWV/mvu22+
	 Wb1fNzVYg1FYSOTuifgxxgY86ucS4xhdIFJvGWal/6ch/p6PecyqUcaKWooZdLdP7CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
	b=5SVqOmZP76/4o5ACKilili1aAjvPiJnFUR/9Tdk26n/VrKBS0NC3GZPdrd3ZOo2rYM08
	 Ks4Wnxfc1rcd8PwKz/Qv1JZ4HQrpEIr3SS6Buvg03yFLIPVHDmqLqgmXGMZXWG1LAx+/q
	 lAUPNdpU8nLKeo6ssCIcbmBU197H/Oq28r/WZC7aq0OEHTtQKTVtuxw6GQqRsCaqo1Arq
	 /cdUqSUj2wzNnlLKqrCD2T9Q59WLHUfp3tThzwBWf3Wtt1RhjNWmWtEG75TUJoA58WfkM
	 aM8yqJpobIZXreUm/Ng/G9a9tvycylDKkvx6U63Sflv0SK4OBHkOsNsw9AHkca4JcuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05459606A69F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05459606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so101540081fa.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052124; x=1796656924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=hx47CPH8tywz+i2N6ucZRLDlORkzFGXUNgrYh38xafnUP5gpc5sJc+v6zlS0rM59vF
         9EU7zyUd9P1rxDGtPUE8K/SWfKRdefYZchwtH7BXqDvEtwIGFlDWaJllkoLeo2M83o2p
         plPawixPfssxWpSw6hbr8cgP7AjwWdqALGIT17V9+WI1LQF9rxWeSbEMOtvpajM4vYvp
         dn93ylW3lL6BBcJotfMiGLUMyOIWERTHbPL/ePgvZwjJ71ljsoxwqm1Q0jR9GBBOqhKG
         7WfJKDmHkzleML70sVzme/Nf5YC/Pez5rr9c7p05i7kiKPT2s9SPCVXy1e2s1n3z2H41
         HTOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052124; x=1796656924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=uQMTsSGZl0RugJ7IlYQaLX6Aeg138G0ApcNBJGVwZqNg3+yIXU3CGKvoJgcmydYcOo
         pJ/INv7tVf/OFoJdjEL2f1mBPimciUKp/kBCALktBYmcj8nJ+Bw9/2H56prXVjmSxKjs
         lhNojExwYdY2RPXwC16kXfMXthW3/riKHu+LbtjU6YgUKpwfWOBBNxSnaMlkFGtOxfVo
         cOImn5sB2jHqBnaOVALZ3Qz/NH47ikPgulhxV+sspDK7sC5kZdyVTNtQdMH+0b++SUQG
         s7jrYOsuPNumt7gno7hhAkdINDTb+RetGt7fTq/Ikdq9bij09NuHvM7DrHpbaFBfkGK3
         7RIQ==
X-Forwarded-Encrypted: i=1; AL+hErFL/8QnXMpSauewXSeKGWRa/RMIOhc+9k3vKOSXZSmb9rMeAn59Y8lVbWvUX1+3vHjMrGlGTN7D950l70N0@vger.kernel.org
X-Gm-Message-State: APuU4Z8GV8t3BFPFC45zcERfZVU/VuiMKYs+QDGHf4iBE4MTRBm0zDA4
	hx4Z7jIJU4JqTEgGhimw8R+J4HTRAEfsKgdDGu7YT3zYFsU6vkj0LtX3
X-Gm-Gg: AZFdTZcwiuRQDRlRYKU0k8e2SZr1XsOsBJzG8Pu2+6x8ZdSN75mmwoZW7XYGIOetG5v
	edxhf1uKPSWCFTIWFQO0cJNjBsol268HP7MfxvUsFsA8CrZK2ROJRpyhLsGbaeJhSf+jWtmN1Dc
	+EGdmWN+wGDgPwpRaMInibbxFmpzfaTa0DyP2Sinzm4vQ1Mks5TWY9cGXZSmabBufSyEhrUT5Uy
	BW807SWM4NdP2ENAsaomeVdtWp6zJPDmKQkf+IdgQs1VP8Ao3opshAuJD7rnNQywZziu8LXFJwv
	GYldFxYT+FSRtZGr5EsUZIBcdNgNRJEixgUPWrkOoU/4gBEFkfOuCZHFhswPqcxVX99z265bBjU
	UJIW6Qqghq1gAXgYlMgIpZOETSjAuQDJT2GcwidB9Dex3El7fFhNrJi5W45VMQFAp8iSZ59zkRl
	k4PAFTIM8rm4Bjsfmz5XjP0ocUwlPjwXIH+CLaT5iAnsp65eH8tAXiCmC6O+78d2tywSRoq7i0o
	Xnx2u67+RylMAHNVJ4y4P7TXG3MYCv/SB1/5WpxwOnMHI5k7bGPns9c2QDfCVQTe8WqypOrSycG
	p65OtgnBI7hlJrBj3jWiUS6ibpZ1/gU887sRkYu7MYJ0wf+1g6i0STbFAKPEYXmL1YU0lST9hEK
	mlb28e99FukSbqZXk44r6zSACiOAo9oyhWlkgyTkblSWOwEVeF1t5gx2NL4RSZ8YZJnjLvVjxr+
	AmUpUa/IHjcUqnLb1xwK++mSck6f2tqdtJIW75/bn33qFTLpkUBm8M
X-Received: by 2002:a05:6512:31c8:b0:5c3:3ec5:8edf with SMTP id 2adb3069b0e04-5c33ec5910dmr4202843e87.56.1796052123758;
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
Date: Mon, 30 Nov 2026 17:21:57 +0200
Message-ID: <20261130152157.1120287-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:55 +0100, David Heidelberg wrote:
> Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
> disabled until a board configures its actuator.

Works with this node enabled on a Lenovo S5 Pro (ERM motor).

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
