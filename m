Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214213;
	b=sW92yyMRoN7ARLjB1STty5spRXW8yPgnerF8gefDnIyNIUvQ+avNWXp1fJzu5dul6Pi+
	 S3aw7tQTM4MYG1piB0FZGlV6XJFO+GQCQ3KQpMJclVMVon5hOmcXd3PKMOZzhbc+/UDX7
	 Le6ORffJZpPWWik81acYAPjo4epbVYhCWo3z/yrm8h/R8O6pBRj0WOjVUrtgdoJZEzTba
	 PBy0rIO9/jnnlNTvu66fCUINIBl9RjAAOiy/M42WCX2rbHWDXS+wbqOnRBkKWXODlV+4y
	 +59ZicT9Is/Pgk8CdN19ZkPcIzdNINzx4fqZS7ychmJMP7q6l7OqM5aVaLiDI49qKgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fdvQeT2tSOSibcyiSAnh5QXpt1XRC618sB+TMaKOitw=;
	b=jXAN7V4P4R+i6O1ntoW8fJnTiEOi8eT/dZ/PJzZgP9ArGMNErm3SBgEcmjexwIB5YNQ3
	 SFcdTHDTTvW2N/nqHg5KZCIQ0zwlGBxld0y5f6qrGBE0JVP0JVYuNsTdJQug/F8FzxCub
	 ePHkg5cAuuzwQ2stfEdHiuvvP9UvdsJ4IbKUX4aB+5UEDAN0yJPEsAtkNSpaJO7a8Tel/
	 AYk9zpQAYzjyIRIbsfsGWvxg8XwGZDLaVJXBO1hPxaST5BxW4D6S0AfvGox//GkBXG1c2
	 EX1ofocVwVgh9l/+Ly55MyZFpBSkp/8ArpSem2Yp0DrSUIrbNpB332VSdkC6YDAGZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfmr8JsF;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F218606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfmr8JsF
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862df509ccbso1587610a34.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214212; x=1797819012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fdvQeT2tSOSibcyiSAnh5QXpt1XRC618sB+TMaKOitw=;
        b=cfmr8JsFUBq+AdnvIACnb7+c0smSGSIwr+etZ8cQHOnkZ2/F7nH1aavjMmEo4CkgpM
         Ko1sDtnkpm3pNg5NQzE0c3VVr+jVi3PdEJUu89d9TQ/96brD9qBl+qTmjL+tdmE25rdh
         CMbNeYL8XPVaDFCo2fAAJw3p/aI3ekbqO6d04JOwkNYVQTC41MGHUlf8tz9Z3wnbSZLf
         rQFCRzSYGciB9JTYPg9Fd7hQwjRHsJx+syLcC8B43z9092dmVjnIfLFidhzEdWJmAabN
         u5SdyiiPfYh5EOeOj1OwcmeFp7i7ENy+f7NdvXDGjq3Am1SD92GWyKQ/XJYm6YKztHA5
         ge0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214212; x=1797819012;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdvQeT2tSOSibcyiSAnh5QXpt1XRC618sB+TMaKOitw=;
        b=NPGu61SFz0RQfaY87SuG7K2g0p9demJTTt5xZcTY6WxOb7FDvuHBZRLmw/Xq5xRoxa
         BOYLW7f+JTBbFmrap6OrZ8AVcqxhvjdUb5GUJDXFAOuZmMf37zkry9t2KEQaQz+AMCqU
         Yxyj1hR9t3azjxgvfpBpkn2Wp2mcrmj4F6TTloINsYi+axX5KGtXeGPvagNf+cUIvJpV
         htyrAgwEZOCls0VoWjhqGY4/BgFFea5FB07zFMoLQNPkHAnV4tHAcDRrQT3lWJcjZEdo
         mi8HnSTIRazdGwfptlhc9E8gCkjmxibnnNLjvtPDzLx0JFXwM0CXPsy7apy0azt34u/o
         sgtA==
X-Forwarded-Encrypted: i=1; AL+hErHlQCUYe4u4zfzkNobZByjJTdyYQXx4wCbXohwH4cjee4lA8Dyr4wPSZkaGojBxGxpszshEP4lyI7tK6UmP@vger.kernel.org
X-Gm-Message-State: AB4q+uEWilf/ttf2wxJ28hyPLdEy/PfSNfe3p+fllSTQAe+0jGjn2P2p
	Tu+cIIIODcNE6xUepvU5HvtldTozEZ+DvVdrexGj1w0S1AKNE9Z27+Db
X-Gm-Gg: AZFdTZeAMLV4JNB/bQQRYesOJYH/1zDV+Etlh9+EZYN9jfvSAeoWl3FtAM6B0aPfUr6
	EeVjXy+9o3l6hBSQzs2vNIsBY9/9UGa6Bkr3nmmdqRCwaLqYjmnEWZay/MxnZF6HT7qtmkXlW+i
	naESzDhEWuOcPeF1zH0ufx0FJBQVonFZluwi+wfjF8qEalTA/sTssml4gA2fgdCx/whq1msO2NB
	hGhqUri3WDZWvx9I+L7KPO1LWvTpwXDgOgIykMQN/Bc3HmQlXsbycdAzWRM4r72XoVjNTHOvq1L
	oW/3+uZSQBnc+ioQyCyDwNl8W1BvqmViD9SWJASmFzuNqtvBbXs7YT9CYEOPZeiBPh2CAUZDfjp
	sS2oeK7yVSahMolxd5Zsn4lWLpGrq/QpBt0ePlmvstByYc6rhNDbyacpCCrg5xtnQbAlyO5cmbW
	QOMQlUOkO2PcVfi4q+XMD29xf2uD5Z5rcA/hOKtANRY/AF+1e+OLl/eQxjsGu0xDmAmS8U0zRGD
	0u3g4FRncu4Xio7xWEK1igxfEx1YIOxorkqB/+0Gb5Ch2swreVopoJx8DbnIBYpAItyrwViP3oJ
	WIkBnPjPF3c9fLm3NwcXopFVXO+BerfXbgMuxrFXBdJEt5Y9usganPIVC2twcoDphBOuWzmqloe
	vNUzE6wwvNa7y+mabehd6QktmvUltxw==
X-Received: by 2002:a05:6830:3915:b0:862:ba3a:f04b with SMTP id 46e09a7af769-8646f7e439amr6903842a34.31.1797214212004;
        Sun, 13 Dec 2026 18:10:12 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm4561378a34.4.2026.12.13.18.10.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:11 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
Date: Sun, 13 Dec 2026 21:10:09 -0500
Message-ID: <20261214021009.2367446-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130131510.81257-1-hppiscas@163.com>
References: <20261130131510.81257-1-hppiscas@163.com>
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

[1/1] mailbox: qcom-apcs-ipc: select REGMAP_MMIO
      commit: c69951107ec5

Best regards,
Jassi
