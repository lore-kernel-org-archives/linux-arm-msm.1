Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546054;
	b=WIlhdY92N/WbLqEuFm+tfQAzAPJcHLXTu4YOvnAF2F8B6eZIJcsc0zzw5h65cYlQfOMx
	 vZ5RfnRoIoYQFJg/vtXeBcC0sa6T8IHh4FTGYx7QOiri/TVhJhFDcBeXevb4RJ4p4gbAJ
	 12ijkcfHpBRa4971Ork6XHmfCIZfTQZ0Qq01iTlGI/TtOaZnhlVPv8suf6Y5MHPeBJqGC
	 CBXReE/9YRmr0AT7uN6Eyngg9NZXfwzI/TgauILRY66vuzheY85Q0OFbI4XAg8Q1hjbeF
	 OVGuwcIiXsWN/lOg716/oyNfr4bavhYF+yg2qfNJZ/9u7H8nQjZ5MKAjNHjmOsQCtkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
	b=b0vt3htUAQenjlcptEj07qauEnxGdJPCCPOakHnEdgOJjmFwDDJQFX4Z4+tCU4cL8LCT
	 BsYx7IWsdrceZNGeGlc/5BxdaPfWHJl4cGbex5XvuFZOXatnpMTtSTs5anvo1BV6oZATQ
	 0PvAUAD/z4IVZjY6HDJu99nVST1Hdr8iMCuWAOWEpKGrJPMl4ckRX6Orbi/xvcYqaZkzd
	 OSUIHx5AObSKiJWyrCH22syd/mmcBBtIr3rS7fk1/s3dHJSVfxNdthCl6I2yzd/r9+drM
	 UI/ZTYw/1PewgbUeg1jB57mOWUaP3WVaQrZzoEZs5dAkE3Tv722AYW96GyJPir/D2Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKeclBYI;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499B2606A6A3
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499B2606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKeclBYI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1d46385cc95so3362293c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546053; x=1799150853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=YKeclBYIXhzSMmcvCwsVjkazJIbvVferiQk5OuYT5eJJC/+i0lqpztgTa6d+xX4FJI
         zyD7qMsxCJ/sVTWShHlZvRevd3r4RQQoMlIhaKOHugZAg+QQVgkcWPvvQv6Ly74RLAdW
         aoTMN1siE1gzK062iv8mu1f3XrjM/1LYdzsOoWxg2heDntIg273Hg8qBaDLD5WEvgRix
         QG7zfStjuEu84PXSKHV0NILQ9+tpVxDk7tyI4uzO772UNCrFLXyrdEFvM05lxfd7w4LJ
         ie5yQqFsdPod0r1lu8BENvotQV7X/gEIMmFzoi42Lqi/89J54zk4uMl6Z+55OINPOoCb
         8b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546053; x=1799150853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YdIu+oXaKsm5/Tu0rWHtUV1Ic+pH3TQKzKTLN+FMOk=;
        b=s6MTlMqsL0n0ZhKz6g4UG+cCgJvqN+cLp93PwJd26mX4wjfORaSRZ8KnPetZJF/IWt
         0rRSgMi2Idr6kc6akWzK4uge+sbutI85TtKrJKck7T9EcN8yCpLWhbb8hLtGfIDfXhPw
         sibkHIUCWE33c2tmtqFUbvEqe0QJl51Kn//ADgnp7VHxmcilHpjSGMXeW4h6M468TN3w
         BECKCznrrRqJcZpkzS1wmVTgd/Ex2B3lgAiA8E4GYge5ecMJ/uNdTWtr0YinYTqBmXQJ
         BEvcAk4PTqaLzep2W+KnqPbXCgyVyJIm1t50kwFS3wJprNILZQ2MhRLbQ9cx1U0ghWq3
         b6Pg==
X-Forwarded-Encrypted: i=1; AL+hErHkE068vq0r6LmyLXbfoMxSaLqcsNaRQoBgI3znuDJpmcEUYjL+fHHXazifwQtotoBaAjpSQ9eADEOpGfti@vger.kernel.org
X-Gm-Message-State: AB4q+uEwX21Mt/Tbar6C2CvS9MtvUzw0aQiixKpVvq+gJiWw3elakOKK
	dQBW9t/ZCB2b6YA3alrjtcnVyStk2ggLI0f5vaKkMw+Ht5t+EbTu4OEx
X-Gm-Gg: AZFdTZcukLlihJTKi7DlqLXSb3/MWz+Zz3A3JWujip7tnl6vG/R7QqKwMgwAaozCsOp
	UqIG9k+PnXjefcOZLeCfyIj1RQryYU6X3OqD5Rchynb9Gv125nqGeQIFe8p4e2tprKI2InVtP5x
	IowrZEfjgqi++B1PxgLvLMBifHBfAYAvQt9Hz6JHg/z7SBIoAnXdnBjW7TFCav+C+CHoFcCfUI7
	ONTW4py1jmXgBVzXI55ZJWqUZ/pI/w4rjrz/75l/O5NQrgoMgkQH4YHNMO43U4CmpiiW+gKjPwv
	MAnUuuZQ6vHGd0tre5yS+P9p3m7q/AHDATKH7JpoiL1c40cjtQAQUCAKb/qQqQxhLVlXYLninDH
	Zw9I3F+zUV+pII8tfqDuG8lGF3CwKrAfNiClXGekts3Cmiwy4GIwbwJkS0QdTgJfePpDMa58Git
	HUNpnpO2YaHpKd+pk6aJcooTKiyfzdIYFBtSDAtk5SsBJEm4ybIICC9chljtkoiR9OqxYQQTBzJ
	gqB7dzaXn6//0mRJmOylaaNbKYaqSlgkh+RI+88e4raAQOE/sVNAafoUpQn/xyg482NujicUdfN
	D3+eFcf+fxHZjll19jJonZhRqR7vaEBgqeQZmgFEUlr2WtEwJVEKLaag6YzCJVuCQna2uyXKwjp
	vepRa4nNeED7jcFRx0qL2Q8dUdS+A43aLBmhqgF9sqrjEFv5AU78/6Cv8xCocFTwBsziZzIKvgs
	iKIKe/w5cd5E8QSybnQZuiCmYHltJ8FrVHVdFppdXkGUdDylvAseawBqKuQdRGplWCgy9SkwLFV
	pObnGCeWuyUzdQan9JMvm/Fjv+r1Q2jLMFhj6k0uTcbKPmLE24KELw6EJMZxrKOr2EmASN7HMAU
	DRDS9FhuWrI4YLWxWg==
X-Received: by 2002:a05:7023:c9d7:20b0:1c2:7fa8:3186 with SMTP id a92af1059eb24-1c9b96cbd2bmr20051105c88.30.1798546053353;
        Tue, 29 Dec 2026 04:07:33 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm100891236c88.8.2026.12.29.04.07.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Thomas Karpiniec <tom.karpiniec@outlook.com>
Cc: netdev@vger.kernel.org,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Choong Yong Liang <yong.liang.choong@linux.intel.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Coia Prant <coiaprant@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: stmmac: advertise integrated PCS interfaces to phylink
Date: Tue, 29 Dec 2026 04:07:30 -0800
Message-ID: <20261229120730.1510570-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
References: <SJ2PR11MB8401F5C3A075DE2A0013E063E4872@SJ2PR11MB8401.namprd11.prod.outlook.com> <SJ2PR11MB8401D53F5519472525156BA9E4872@SJ2PR11MB8401.namprd11.prod.outlook.com>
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

On Fri, Sep 18, 2026, Thomas Karpiniec wrote:
> On qcom-ethqos with 2500BASE-X selected by firmware, this leaves SGMII
> out of the supported interface bitmap, causing phylink to remove the
> lower-speed modes of a switching PHY such as QCA8081.

I see the same problem on an Arduino VENTUNO Q (QCS8275, QCA8081) with
qcom-next-7.4-rc4-20261213, connected to a 1G switch. The PHY advertises
only 2.5G, MII_CTRL1000 reads 0, and the link never comes up.

With this patch the link comes up at 1Gbps/Full and traffic passes. I
applied only 2/3, and I could not test 2.5G because the switch is 1G.

Is a new version planned?

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
