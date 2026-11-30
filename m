Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056033;
	b=01GVIAR7E5ICA7cTHTavI8gh+r3ealLPx+ACzLL4fW8G8Jh+GGfJTOfIU5vALq9sGnnw
	 6zrali6ysiWKsOfx4jWtb2GCjS+urOwUxUXHoffn+8uyKEAi8E6wwYJDWWNY1clsjkPOt
	 JmHwd2XYFiUXRbsNtdFpRIdzAtibKmqdIfEIPoMvxQkxj7RRYg6SZ2dnd5oaMb4kJQvLM
	 Kvaj4GSJLKTF6mJd1i783KuIw6EEKgw8eaKWQA2VC8nNzQGyBeOPwuC6pIpKT3lJHSLf6
	 qP91G5yf56plOmnkO4zoUtQ/qnze8AUpAI7CFO6cP2CGwhDfVOAZhf9W5GsDgNBCZIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
	b=iZfUpd2iamT93GMxresW0FYI0Yd/IgyiM+um77zqQ/gb+rvaZuvs8E5KSvkM/F5fql2G
	 MlTxWn2PHQFO+tM4EnV6420GR53rN/RbFJ1GLCdArC2GyOx6fId2qmVGqeiLIbKPa24R3
	 EAYngzRgNPwuQwoj9XvV8ozv+hfYdHZhP0sYuspxqwryr8vb6zjfRay1ABm6uskenpnrL
	 CmQZAazwTIeuOy+Hi3TtahVERfcQdi5SDzxgaSxkDAHM531rlch3ropOACFVdGJti1vk9
	 bQvZgYzx3XSQpX/z24flOgiqYr2EbVRUaDyVO0weojZGeElijbQpWwpXykTkYG3GtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B896606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B896606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae85add512so91957841fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056031; x=1796660831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=XgUA9ug+Oebn1BWTwrJKf/t1tAD+C97yIUEIMKB9LPV5iGvwnbSdSLmyMAa4QoSsr8
         TJv9VuHWdGuAft5rl3S+aZ7EJRlSYuNbmtjKBTcGQyZ16/zsMnNvhML0EQ2/28iK3Cdb
         KGe/iK2A6SXQETWtNvOYlL5GRH9dgIPhg9BL12krGQ34RlTbg8cYaXfT29Exqrtc5Aj+
         XH3IDdlTX9ZRZ1F68KrulI+jWKVB8K8RaFOp5XMtfXQs1F/vpvw2RuHanw9oKQXrwzb7
         qWnKk7Hp38QUJDDyt3xu2AbGzUNJ1or4SUMhh5Rq40sIROhOsLzkO7zyDhjHJHFUZ10c
         yymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056031; x=1796660831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=cD9qdtfnCH+OYKXQWYkAZ7Edkg/tCke6jbUwaxPLvQZkJ20eyUL37DA+DY6ipCMiM5
         EVxDxAW++/l6gLR5EAtPsq2Y4VizFGvxLSW81SArtrCOZ4/1USheyMQeFfvVIFeBeMmZ
         C/TVFQoqLZxZjXB64vUWFh29i0Qp3r6xgJIRFMS4CV2D1yQZQTclBbcqIv9z/z3JaYny
         12toTX27uA0V3ozMh2K9cCXLioEgyszzUA1dJAUC6duyfCPdtAtQqhICHwHqDczFRjAw
         Jj7wY6Xn/n2df4CdvFXPgPf0Xyh9G4I1JDVc5PKRt4H6l3oiUH1bvBHRH9p9BY1Ojph8
         avCQ==
X-Forwarded-Encrypted: i=1; AL+hErFBwleS2QlqNehF80tPCZvb7C2se3sS8w6TdkjsIY3BJS1HnEy3CQPYWT4d5K1xVwMNpojyiFJ7pxQXiBHa@vger.kernel.org
X-Gm-Message-State: APuU4Z+FqSymZ77qd7dlm7Rl3Q3waCJa1Vz5C5HSVoTjAn7kjM47dsCk
	KczHMR24sV2hILc/4YjsZK+9R4seydckjgRKZFe+uJ+5fNa+0HTLuBKJ
X-Gm-Gg: AZFdTZfb06a4gnR9yBGSAA07rrSeI/zrgwL2Bef6KdndNTPlxX9Ms0MopOVUx403Pe7
	kRu2AAFaxuSOF2dq92sR1KbIegAPFEiI+jeG6Jyp9UlMoEgNfofAngPhrhwEjRpkMeIsqDiNlEF
	xMPjZBmYPFqxDXwjruG9c4ktZqk9RQ0cVp1Zf4M3WpGiZK/Au3dkleKygS669vMC2M8VIK72kwT
	w67l1kmCTeDPaP4gwcGpCMKhA871WFQAP2pUCqSiO+gcCnv9/8h7XDx9hyP1CCWW/kP5Z9rTLNZ
	r73EmRmuA55bcDmlD4EzZAeWCVRMz2yLE3WdulVjbDZJnrX+2zR5pe5xAd6Phw5umt6GYA7ZAS0
	eVFgxEeNULYtlFXVwOb4/YPN0z0Z9qYG7aR1S3eIbDgQudWA/pNtO4VXItokgbXZTNDrAUvS8pc
	Bsv5a3sfs/pbigo9rcVcgJU7K+Xcy9cZg23DD+DPMUNZQSFlrvOkU8EOpBPnHw9zDOaopIKs9iy
	hY9e6gtDG+4P42MS0d/cEuaoesuBnErXzK978SGoSkMTPu7ZQ0EEaUNEZ3Dfi5CQ5k6fxBZvJEi
	N/Xd8NMltMPAxEVfURbdu+dcjBCi80af3Vjge2hePGwWFW9fhpY/veMLB82Ij5r/NFKBFr1iLxG
	3aqb9KVq1aRpHJ1/9pxbiLCa0zU7QnZbOxA6ZBRGCjbhN62ZPHZKI8U0NfHTZ3DvV1yDdBuM0eS
	zlLfPidXl8ChItxGLidHbmgeljS1bDgu0=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83820031fa.5.1796056031334;
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm90175201fa.15.2026.11.30.08.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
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
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:26:56 +0200
Message-ID: <20261130162656.1178045-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130161634.1162156-1-gabin278@gmail.com>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz> <20261130161634.1162156-1-gabin278@gmail.com>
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

Same on a second PM660 (Xiaomi Mi 9 SE, stock Android kernel). The
vendor driver sets this register to 1 (800 mA). Writing 2 reads back
0, writing 3 reads back 1.
