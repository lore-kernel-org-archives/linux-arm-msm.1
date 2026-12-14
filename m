Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214237;
	b=UU1O8Jco/Q5cGCBJ26JrCvjjbzB67oS6mgG2xKmrwh9Hin+6YGToK6KG2emox/ewvC+j
	 xTlLiEElokxUKs7b7jnmLOcVf6jN4KMtp84Xn/0wWWhhTOCR4Dw/EmiwMX+B313FaVB9v
	 hgzExJVCGI7Jgd0fNOeQH/X/NZa6ghVFq6jdi+nLgvzz5HEm7O+ztidnaNgrcdLGMZusR
	 6J4IO8V+qxjSOVYZ4bTJ2nhFFaPpW4dig1nPxdIRqHv0joGKJTc1wzgho3vhWgiGeitMH
	 E9LL0bb8498CJPJjukKpT1Pp5Lv4VwR16TggR9DJEZZYPxHVlPlDGGYUFSpNSUyfvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
	b=TrmXYlw25newCURwEJazrXdH5DwlzbLbah651jISiuL/sXG49NH1CMV/MfGXJjNjMPUy
	 h5eu+pSY+01fE/BGYb5vrcnGoVIm2mYuRy5wO0zch9NuZT0CSDZXMY6+DCwPO7nwufb3L
	 g27HbEl1pacGP4CKdmMDQNjAf/4mxq1phoKXl0+fNzQR5vNn6SIbbx+CTd1tg0725MGBN
	 WTY/LX+CpMlVy/Mip+PZy7ul/8eKhsb385Ge3UOv7zqGBxbNd0tWgUaibSZXfZMQZLMPy
	 yiR8gMeay4yvFF5eSdOTBMYIGE1FR1YG13GB5xWQi9LDx76tJpIkP+vic5/wK67MnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO2Bgaag;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B747606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B747606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO2Bgaag
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4bd734cf350so1467116fac.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214236; x=1797819036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=WO2BgaagsDfO/+vexUH3pm+KhidvVBIkYcf7DfHMVO0S0JQfYWoPrXKqVPMOQ5eHz/
         hoXwH7P4YUTDwSYA6dU3hm7AfHNrL6WIGI/XiomlrlRUfjCVfg/HiK/2BE6uuJsYOQVY
         PnsAbwOeF9kBHaNDoopTzzUGwCaHGbtgGF/Yzah9pkk1NBI5W0wfwQJeLdStOeBhj6rE
         /C47VNKFl0Da7OgcPgGFhiiWPaKl1F4uv1SimZJwHl0HDfP+83+GKmRtQvBF4RSvw6AR
         IYjZkN3GP/ZclhKPeFBMX1PEjEmOSyJKzgHzyTztxm16fCO03oeLgxw4XHpHduyKCvje
         Om2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214236; x=1797819036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=LZBK0iISxoLOr+g1QqmZ3TDa6XBa9cAUK/KMKqSvHcfnbqHNuP9Ucq+nCV8r3GhF3Y
         /OUWRo43xH9B30Q13cABtBNCX4YN74JDWGQguEq5WeRAKOMbJ+r+QmxOUTKNS1fZyWes
         6QQT1j5koj/g2fNS6x5K0FooSW1qA5mhjZQL7YgTcqKi4JYM+80479NKMZYlmKEg1Gj9
         hW5pmilV/eVNFfvuIDjsoIciodRZm7KkPFu1JJFtBwEVDD+PF/FCWmUgDMJOPm4cU6Q6
         L8FNOvT/YBeziIWX2NAWe39NJTSvj9JddPzoG8Rnh4rnh0YlzT52+sykzUVmW33dRzUc
         gSmw==
X-Forwarded-Encrypted: i=1; AL+hErGawAMU1TjOWHKvgXXKY8BXyVf7UOi6j0XAx/o2h0LZ8GzUNVv2gXz6gPl53e6qC/E1zsU8flsvCe24YTFj@vger.kernel.org
X-Gm-Message-State: APuU4Z+iZDk/c96QY4g8A+Q6G0IoGJTWcE3pnD6mzjZjSZJniWQv+Kov
	IDN0u1c3tqww6Z8E3IEamzk2bBC6sS0+4vY4jAW6H4YBfhDn/zTK+/NN
X-Gm-Gg: AZFdTZdlgYYoQeSET34ZNP/51hdOtO+b5phX+mbuYUEQ1vbcUnwFRIALoahv5AseO54
	ONdvySKitBLeBtNIu9nB3IRNimaIWYcgQcuzkLg1bxsPIQD7SYLH8g53tqfTSIcCTA7zDMRd1pi
	NLdYDTWB3DQUEFqVh2lw0hYrQRqzgN7XmRwiS5xK1UG2G/0p8XbYV7cAB+/R+Qz2Tye61K//iNP
	0NoE3cG+/YZhzRiAl0tFBpewe6OzGyf4TAoIWLcYMLhGSQioIo3reHzfLrBsAouZkzwP5vi5wiz
	UIVxo5g7IhdfBwWVyf3mdssr86VYsa4ByhfQlKaYYM5w30CLNojrz2uZ9+BJv18+OHxO1ReoYNW
	iv7ujuyVVT6tZccP8feDp+2CnI4jqjnoaFX55ryyqnbL1JmagdZNdPCHM5lsV5HeX56lZB1xDj9
	id5E9bvhR3FrVlsRbIRf2Qramh7eYOh/5hy1nwNPbOokRwAw1hzb2ICwzttYYMLEF355QeeJ/2l
	2e/T4oqf98GUScHscHDVr5E07hZgHOUifFW11WOy7ZjdpSp5eiHKvWUtaO+iSpAvbHczv5s0d8x
	o65FbFeL6UXlTK0ZsRajFFW0ymJJz5cvxP4TZakF2eq/id1o8LLqJ2Yt4UOZsVViHGAzIM2b8w0
	MScfXkLpFDuvZ8DDzG4L7nJ1rPuudgQ==
X-Received: by 2002:a05:6870:1b84:b0:4ad:5e50:9ab3 with SMTP id 586e51a60fabf-4fe2aa24442mr6033594fac.21.1797214236471;
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4149385fac.10.2026.12.13.18.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and bounds bugs
Date: Sun, 13 Dec 2026 21:10:32 -0500
Message-ID: <20261214021032.2367687-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      commit: 9cdb12c0225d
[2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      commit: 8fe25d747b31
[3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      commit: d4f6c94319de
[5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      commit: fa59fd7d2997
[6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
      commit: 88bdd31b74e7
[7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      commit: 41cdea157165
[8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
      commit: 0621adb3ae25
[9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
      commit: 44e07978690b

Best regards,
Jassi
