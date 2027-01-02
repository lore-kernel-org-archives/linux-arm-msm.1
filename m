Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885558;
	b=h8GD/frRqzpWHueXVOe1gSlfpuxHoJLS9ZwFWttRvOS/+krtHII8w3NQ1HZgoRs4j5a+
	 YAJ6URRJRqlde5nBvmwxb4NbLXqF2GHqXb608hQnDA5eZgi07Mx8clVwDr5/JlXw9yhHe
	 6Rm1LBJWfjMcEh+5WA91cPAUUDusV2x1sx6wQRLg3JtugFX9Fbid0Apcwa0a4X/DgpE0z
	 9a8Rs/JfxVxyXCZT2rgxUrPOAnaWrEfok9AmCujpX6CUAqCb5M1sqYNC+C0DBHLqBhAOW
	 sMnQvVzNq7uW+5XZGcGknxEq5S2pD7PN9vAN8sxW6tYtOpaAA9n9CnBPC7/2XHGNWlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
	b=2guLcYy2q4TRvXiqjkM5dECP/GQLqCNZ4qP0cIV1OsSfllWmu4CsN2N0Y3bViHNEYX01
	 +DSrkNT1nOg8VQA5tPQsCjqEpXMBUynG9tXuJkGgBn3i1rqY58fnVN0Gx+gtS/kRiN04o
	 dNDmNanDlU5L1yvtdG/Mtk8CE7fYaj2fne0WzyhzKk4f3is/JoOzxfjKDYN05X0Gkyu1O
	 uQfGPhP26IPtZZAx8lbmki/229xeqqZgdu/sWUC9RhiOvDnp8rHkJWIFtwDUQK/ehs13G
	 85jVE3ZZnEqsSNYL21LezHH09EwS8PK7Ao3t2fsrnHjHtuancCH2tThD12KwBkPHeHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BF1606A684
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 10:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BF1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlC9hwcj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso84932015e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 02:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885556; x=1799490356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=WlC9hwcjowUtVZ3iPZ+/E5zuMMsjcEHYLxYAzXTO1dG5yBpk8F/Vm+ry4Rh+tB9ivS
         7Ua1VRSWVp8vJbWzxcCUs4+ZbgAaBPoD3WBC9GbZZ3i20Rq+BGh9XXTVCWR5Mpm99kQi
         oiAE3Bh7OiVJWdTgtymVNSGuUG8I7BeJMP3raErtOD/Wi01SDsy3uuff9fQkU00/BJhe
         5RCaR38+zK64Kq4im+l5XJm/5FSO7GhYiJy2Qmd0dryXdAB6/QrnawzqlHP/CwabTGf7
         oA+lCj+3y3Si8UXSIX+FpljTEH5kdxN24D0jjIm+FesFQR6bMVi/SNznPc8vEnfM2oc5
         XgVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885556; x=1799490356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IG6AE0IO5XTm8eF8iraFXJnZz8WZMQP8DUdOYJnUgnQ=;
        b=MwftAhUa7fm0hAbP07tKOYwTu7O/jKjEgd+k6Ly/SsFI7DSk0kcnzqi+5e1AoJgOaN
         MxnbfJWfE0nalaGTwNZXlIR1FchT9/jfy2Eots4LBsfkOUbyPEdRtedxoD6GWkfZmh7D
         T2lyKRVHWU6R2zZBngSM5s8k/QCGEzYpXURovNIV5XhWgLd+jiLMy/MEVojsby5Q5i57
         dhxnvp73t7E7Kyy4xOqkWE0Ai7niG8Q7BuNea17A8kgKgfdObQcJ3WlnNdSUcPZbD+IA
         371kz2YY8Ep8HEupBSgVdmtMbaXrTJ0Ofpn3VLNB9AvRNGUv2wUAEbgtALeOkpxHMMK7
         lsJw==
X-Forwarded-Encrypted: i=1; AL+hErHVDsJyef6dQmUwKRzYRljPGFx3lzwt7ThGmTGYoQ7BBCPMxWyeFG2EkSXW3clOCntgGEB0R/L7w9MTeSPa@vger.kernel.org
X-Gm-Message-State: AB4q+uGQVKsYUgoIzGrUSppQf6XF5hAyFb2uxiKjrRx1j1CNSwUEXwdH
	+9leVAacCrtxYROhO5OPcuevqzIJTWYRFfGiJtpD8i7zleY2nmSIqSwN
X-Gm-Gg: AZFdTZcBHOBD/ikydvd16yOQgQ4eJUdrzgOl0fBj/Tp7EMPO8DI516dF7lJwwo6iQn9
	JbAvQuSKe9hYzEj0tarxC7o8qA5LF2C2KA5Kg3LyzMLUHeRdYfwA8P5HcczIB5Tvi0k1aNnVI/+
	SLDpSExOubib0wcdEFysxBgQe3VG3ZruFftqzSFbZ9mKElQseyVIwBovBDlJnIb9qEU0AQ/4S3M
	Pw9SE4OY3VC4PtFpS33FKeUcl1JlHTjLJgr2ayNQ5/EyBd31fM0ari2eax/7oLqI1yhHyG6ws78
	zbKFnAVmAgUM8VxM4olbdx7AX2FdCkDKo3pS9Pct8jOviWDFY3jnxYd2bfrednBGamtZY9Jr75S
	Cz0qaSw46uXSSUwMfojVuQVMeoxMsKfpFFIKJn9VYbvCilfU7ci0IxOL+pKX1LozAv87hErQ1du
	8Mj1+n8fSCQboNYbY3t2jy9oMPhkPOem1bHhRFq29/GWdgEwz55ggx8xTeaZSrvS5amMqN8c9DK
	NMFYwR1vSoHrIo4Rw0ywVnS5lqwtdJdcmj8Ky78rmYwRvkaxKt8FbDPTe5z3T+UZFRz/OzqcR4+
	1Y1FyQukkKNugcjbm6jbwwz70wBPNjnnG4KuWb6yOP4edSaieT21CYPr8FM6fffaDa7+qjIMMG9
	3I1G4
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr556665635e9.5.1798885556120;
        Sat, 02 Jan 2027 02:25:56 -0800 (PST)
Received: from localhost (83-131-181-150.adsl.net.t-com.hr. [83.131.181.150])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1128393645e9.9.2027.01.02.02.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:25:55 -0800 (PST)
From: Dmitry Sinyavin <sinyavin@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	Hongyan Xu <getshell@seu.edu.cn>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Andy Gross <agross@codeaurora.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-msm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	dmaengine@vger.kernel.org,
	netdev@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] net: wwan: qcom_bam_dmux: Don't resubmit RX buffers during power off
Date: Sat,  2 Jan 2027 11:25:55 +0100
Message-ID: <20270102102555.797795-1-sinyavin@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230174350.2788224-1-kuba@kernel.org>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com> <20261222-wwan-fix-remove-abba-v1-3-b46ee0968956@oss.qualcomm.com> <20261230174350.2788224-1-kuba@kernel.org>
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

Hi Loic,

I've been working on BAM-DMUX packet accounting and independently ran
into some of the lifetime issues discussed here.

I have local patches for deferred TX error handling, netdev registration
work during removal, and TX runtime PM reference balancing on removal.
I've tested them on an MDM9607-based ZTE MF283V, together with a
device_synchronize implementation equivalent to patch 2/3.

I'd be happy to test patches 2/3 and 3/3 on this hardware.

Are you planning to address the remaining removal issues in your next
revision? I'd like to avoid duplicating work.

I also plan to submit the deferred TX error handling fix separately, as
it affects normal operation when runtime resume or DMA descriptor
preparation fails.

Thanks,
Dmitry
