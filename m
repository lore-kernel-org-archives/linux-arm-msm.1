Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201360;
	b=gIqYW/j78ftAGvNhX349FotPJrLqs20OdZcxOEm7CR/1v5mA55RYlgP9gqe4cpcZJ3gT
	 BTcIZDecCiC9qxyL35xNwrEdFqK1bPF5Wc93zPz+pXeiBndTAJr7mMWivXjT3LsS4xk6L
	 AqVzGiyc0eMqsTbxF1VCGBqyU5Zw95tQlHH50MNEx3wdbr0f9BIZs+ItAQ84Wbg44fC8M
	 x9QRS/pj0oZXazCCM5f79aqxjxr0hY830dBh7gGVzegtSpPH98m8t3L+xt9Oq3sHlfuAZ
	 tRjo4UVCfVJX+rJvWo+NE+E8S2QFrK1ROXtiG/o5kiwqJvgsPNzyEysXNDSvR423J1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
	b=ho/7kzWpXE1s8TGwsTAFbD/1JkKXa9sKVcJfvx8Nf+vzhUZYYBMD88izTbS2LaeMiFdM
	 Vpka5cn1puwiQS2PiyDpxD7NytW1BfxeydupyQf3i2Gj80nMnDTIhXLTJiIWcqK4X41u3
	 kIsHygxhb14u/O8ykHEfqRs69xxW1kcid6dNniwB8KdRFE7XL9aR/caCHCDeXDxhSLVpD
	 9LKJw7BX2rw2guBkwsS49pEzjBaJDUicD1ygCi1Komt8nqRHmqLTf/v/3VZWzSsF4Ne5T
	 Is6UsxfPW2NwynMCv5gS+62n+t4p4DDqIXlAOwsTGkQvFnd9oKoIGTu9UKhBNLz41ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0rciV5c;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A552606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 22:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0rciV5c
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b471f641e1so11331621fa.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201359; x=1797806159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
        b=l0rciV5c9+MLWaH3wGJuFqEEAABuy21v0YmLpjcej+Leu84SVebPLnCPxIpYb1Ngc7
         JO6ocCg6mgb0GavwU3XOqEPjRf2OIIgP3KaS/TM63c1Hvluk8PxGNWR6FvwOr2IYyrhP
         tPHIADh0YhO8EzVWLgCW847yUy1/ruFtXZb65PdHnRSfWfJn5n95GSbBu02J8FC2fsfZ
         MyHGVMJQ528pMg9urSCEBXvN2YTK76/cBZRSHl+NGKIwog6NHm/x+gvHMpvkdl4FYQyl
         3eUqQ4LYedMyk9xL4um7uqyVuy8l5y9wB94UTPdQVpBMGKaUGoQ87qt5Q9FGZXr2thdQ
         krJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201359; x=1797806159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZdF8sU4dZ/Jf1ZDbLwOckI2jLjvF2lXchgk68+ky+LY=;
        b=KioJhkHxeljIlDNacz2bK3pEVvGVzBeUypCuyS10kwsFZoLQJZBpgrWJd4wH3krSnS
         +QNZkdIvEKkK0WMgYq6uMTA8DEf9XaerFZY3rjZ/YYEDvp7G0WQuzznmE5YMuNkHTQPq
         1S5MjAsU7e+GMTjK2EjPc+KXzqPJbxsaRQV+Z5Ovf7g2gEeCZWtt5BcS2sHwQb04sXhT
         kokt0rGiqmq6MDAHNMxvgi32u85WYvTfcBEWtYc0axPZDzp3Vi7QqkeDsypklJniprlF
         bi8rpTxFplBQfvpTWmt4bAC7DE6u/7E07OqXO1C4+cbWVrn9674cT1/PLmjDJ5JjdzGT
         z1zg==
X-Forwarded-Encrypted: i=1; AL+hErElZTHAijXqmR34lWSQGqqm+6RbLRnKkDG0ieAzTms0EkkSO7dkWlVVDjNe+iJcGZRQLORn3Aat2vUkSZKj@vger.kernel.org
X-Gm-Message-State: AB4q+uE8KfLvGqNi4hYFHg8DjyktXH7eNEXNGUATrUEvtrf3s/lqGo3X
	GMTQ7bOLA1fTnNCoiC1akW/5KFi3aUBw6xjPQ15/xoON9ANgxNJ0b8Fq
X-Gm-Gg: AZFdTZdHPffRUjK4UgSp2JmUxL1l88qKU4Ty+6EAtOqYNRL+Jvj1k0O4EUhXAUU3DDO
	bgM4lkbyMaUia07GY6Z9Uw+I/Ijy7dHoWbkvgjt9fpQZnW4Feo/cD6DnBIsQu+yquDNg8DSBXki
	C86KCbRWw9Jpob8/GXgnBkWQbavjV75jQQJQsQScerXTfnYCVVzfO1m9x1Xrw1rubXPxEohGRhp
	rTvFMZAoCdPBUdFzxrdqphW5xC91VNC/pmAqWBlsekVT3Q6JihEcGCX+B54k4WHJY1Z6Lo+TDVF
	9QMi6hSMBX3lF1ba3rdbzJ65DAhCQnF7tfVppQVg4r0QWiiejM1k0BFQ2MIhhXXF17CSzx48/ON
	k2HIod46iIZaxsXfSozoq0q42jTYpbshcQnIFodHPBlNNceTxRj4ivXFbhKD7sKVUNb5xBtpxiu
	pAQIoiiD7kthzmvX7XgiiHdL1LdMDbKJFM6zI1FIJh6WgS4If1JtiB5w5GUYDRdkXsIShYREY2z
	gJwwZYps6YzL5m1AoP6teC8YB7s1C61ir7psUApCCwAN+syB98ibh9T7a44iBs5JNa2dCWR1ukU
	VVqlfbdsavFt5JgAI4/M5uEh8X20MbNX7wdk0sZt9Zv/Qpxs/ns1SxMpOSHs+hKCKdhkZU0/0y4
	l7kwm8NIUvfTP+NRXS/TkXn7cLMWDc+VCbX4hDWI7s/e3/l4+eW4VpyHeORSX/2+oHM8/WfyDqj
	Qp09mkPHXh114qcF/Dt7aGJ/HGqrYNAvoIPF8u3yHKHTAd1ag0FZIv
X-Received: by 2002:a05:6512:3e16:b0:5c3:a5e2:e7f3 with SMTP id 2adb3069b0e04-5c51895094fmr1112640e87.36.1797201358435;
        Sun, 13 Dec 2026 14:35:58 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf9710sm6109971fa.8.2026.12.13.14.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:35:57 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Richard Acayan <mailingradian@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 0/2] SDM670 Basic SoC thermal zones
Date: Mon, 14 Dec 2026 00:35:53 +0200
Message-ID: <20261213223553.616046-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260330165237.101045-1-mailingradian@gmail.com>
References: <20260330165237.101045-1-mailingradian@gmail.com>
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

On Mon, Mar 30, 2026 at 12:52:35PM -0400, Richard Acayan wrote:
> This adds support for the thermal sensor, for thermal-based CPU
> throttling via LMh, and for thermal zones.

Tested on a Xiaomi Mi 9 SE (SDM712) with sdm670-mainline 7.3.7. The
TSENS zones read sensible values and both LMh instances probe.

To see LMh at work without heating the phone to 95 C, I lowered the LMh
thresholds in a test DT to 55/69.5/70 C (arm/low/high) and kept all 8
CPUs busy for 5 minutes. The gold cluster reached 70 C after about 20 s
and then stayed at 69-71 C for the whole run; the silver cluster peaked
at 68 C. With the default thresholds, the same load takes the CPUs from
47 to 86 C in 3 minutes.

One thing the series leaves out: the cpufreq_hw node doesn't take the
LMh interrupts, the way sdm845.dtsi does with

	interrupts-extended = <&lmh_cluster0 0>, <&lmh_cluster1 0>;

LMh throttles without it as well (the temperature plateau was the same
in both runs), but Linux doesn't see it: cpuinfo_cur_freq of policy6
stayed at 2304000 and the LMh interrupt never fired. With the property
added, dcvsh-irq-0 and dcvsh-irq-6 are registered, the interrupt fires
when throttling starts, and cpuinfo_cur_freq follows the LMh limit
(1958400-2016000 on the gold cluster in this test), going back up
within seconds after the load stops.

A side effect I noticed with the property added: the unthrottled LMh
vote at 0x704 reads 156, so the driver reports 2995200 kHz, and
cpufreq_policy_online() logs "Running at unlisted initial frequency:
2995200 kHz" once for each cluster at boot. Nothing else changed.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE
