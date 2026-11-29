Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975177;
	b=hc0xQdoXpWmXZkqMnbQ9wFzk23ncaWcEX/bHxYBrlgBFTm9WsznPjf6ikNrB+W6JORJv
	 kLpHQOAsCaZmFB2ioyvIV0kPffe30s+TcUvpKdraO0jBnX2IRWGgh1PbryJBMEUj5/ZkD
	 2gSsP2m05/MulT+6ccMT6ADREiUUEPFi9WoiS9REGjohxEoRIa7EQ9cNAIOQsVtb1JTC7
	 xO6JXeDUETdH0XWxf8C2cvsubj5Q0LTp1blIlV2+qZO5kD4gRhgPq9QS4WPHjmNDGoXQA
	 vtsBoga2okvsoSkr40d6ZOCIuvviwi/7kKABLi64t0DzDkVo0i9SlMjfZurk3TiAuZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
	b=j+Mih01EH9MeKaUjyrjKdqTsg4RXqprRPxEE1w1CMqIsa7Ee5MXfAut5yKGqNG+TpCtk
	 RjdiMsoM50/w4PHGH+gb3JLx0UgTPvf4bRw7C3hyZrd+F+R9BsVqkXTtb2/gQ5huU6rw/
	 UBRiM39e0RyUjPCtrILFL3vpEHiSn6Dxua2rojSD/xYFpvmosUBQ01iFO2HHs3uU1oeV8
	 FMvNMm+A/2ioCOgxUDTbEy48/dWn6tjJPiDB8FB6QqHFsv/f7X1dPr3cR5x7nN8wTTY/w
	 t4b73fwaWPPBhW+uf61OLefKsMgM9K0r9M8HOfxkXPLjCJIiSrfTNFNj6nuhsVXKO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCFA606A6A9
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCFA606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aqfN4MpR
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51bf011392so503973766b.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 09:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795975175; x=1796579975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=aqfN4MpRjjkJAuH3Wty7kJyCzt9stqy3WTBxcvHOvQMCN7rVvb/MKDe85qEopDm/HS
         DPFFw9VbmWT6lTQKKs1UV+VLTk4oGwzxHo6Uf0nR976eLUJ9STTBYKCEbwIDqBN11OPI
         Wen4APDkCzJhOQe2DVU9NdfNetYWsdb+R442iXzdUFi4nRZHhs5wS1JJ8vK9jFBXxL1B
         4g0PH4wWhoZ/QdMbY+/jOvNw6a6NVw6ZWjJedLrZZwLfqdjwJbkNn3XNO/JgyMYY3qlg
         zTwPzOJtraNmzYIhSZrZi5vfs4j+SIJMxjnU68OsZ8Q+9q5vFbMg4nZUHIFjmSrv/t8b
         wwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975175; x=1796579975;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXVRsqx943DCJ9E03nVS3uQTFiKELPubHLV+ZWAClcI=;
        b=2NBXdmlbPsUUrLBVb4kMpBDzgOR3eLIF8HVCz9eL9HijFzggKaokHwVghXVX3DzpnY
         buYSrRVXEBo6dB6MI9qhZV5ys550WPmk95nC8rC1HaHxK0DdvctTUL7xHQke8k1mEBs1
         CUJ5p7+pmp+dihbq3/owKn8e3rJAZRMtozUceImgYG21PEuuqSIt2nt1+wPgt3pIxnQY
         efZJaUerDsYMg9m47bXBnotaj0CMW1jl0dZh1E1g9cE9ImbY4HsUva6raavB3r/nLZ6z
         yOirQ4z94cjOwA41DLpxA1GTNZ8MVxM3sxPX+nUzBMc0+fpWPWoOc0VbbJA7mCL3QRWZ
         iWKQ==
X-Forwarded-Encrypted: i=1; AL+hErFv/vxgVVII70dQt2ggk47t9dejjBlyd9eIvnLvyXf9NLaB59Fzz61WAjoC8s15znBbUJxUcf8iqeS2dJH7@vger.kernel.org
X-Gm-Message-State: APuU4Z9/76PRsgVds+ME2d+bMBlkoXB/OzWcfOAPmsqPqWqgbJyFjyUT
	pLwTsw1/2N8OBnIqcJFPxb2Dlu1x4RmhLYhJWun4VQ/u4sjbfcvC7NxBkfvkQcubMA==
X-Gm-Gg: AZFdTZee2W0vYYa3NnjCYmZFqa+cN8X+T5j1zNPCCZbPCZ6m4wg7IDdXd6IHBWuH6/d
	0zR0rfg1kTZ19r9cVkb7VUEe95oLRc6lCHQ9elqg3U/+N2zV1v0z6CCkX33WeWqtcCbu1d8+1GT
	5CKWgmFSsqt8q7kU3eHZme66WgtWmxPXPF4Uc3xrUR1K3RxeKbwPnzD0XVZ45g3VylaTUN7XZbF
	Ncq3WPouMraKthGXkb7OrV4ja4u8UbxafJJ8TVRddua9BgOSFw4jezGmOKZu3OFZj8o5RH3tg5P
	ZP4jQb0B9ynyTxGNDTtUiXwyj0F/rhEBjZgAXHJ8VBMh3Et8dv6wPIUSIjDUJbWqDbtdTiSbz2I
	8sBh38OiaySbmOqX8ddMcoKcKE8JwqgamOKLk3z/srNTttdI8mZVCMydA/dgBeFuR6oSGamp3KT
	dTcmvmLCZc16KIMVQ3ws2MW3Imu585r0qYOWn1S4xxoAZr23rDFBbXa1zLBBqNDgqopPEOOv4zP
	DlrbFCu/6Ro/i8/06xvGMcR+8u7aSEe05HHJB55VY49gYhESQnu+V1tbKK5qBeqiAUapFLTsxTK
	jzZn8DUnU2+m92XFxtw/FyzoRw8Oi6cbRB19p6rariUoL1SaoQk1qzaXJ0ZoCVeFjaQbfcUrLVy
	peJ6fv1qpmNqu9c8+mifuvJe5Sh5Id5AdxPFDK2sIpxmRizkr54wgYR5hBk23hG3NVpoVS47Q9i
	9QI5p5/BK74nU63EIrmkyOJnuZICNY8AMtrhgr+lndQ0FwiRAaGrWtJm3DLj6Xc5RKMpqVB1fTb
	8zXIQF0FEr159tB/JnQjQWrwD4I2LiuK6C0Biw/WLG6C0lei5RZmQpNBLy3D9xECEzKT1CHcr7+
	U+KdaTYP581Ekuo6p8kQy6FweTIMiDpJvQ==
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1791537566b.47.1795975175400;
        Sun, 29 Nov 2026 09:59:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc1b40sm1074624966b.54.2026.11.29.09.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:59:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Sun, 29 Nov 2026 18:59:33 +0100
Message-ID: <20261129175933.2554643-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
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

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +#define Q6_WAIT_TIMEOUT			(5 * HZ)
[ ... ]
> +	ret = qcom_q6v5_wait_for_start(&wcss->q6, msecs_to_jiffies(Q6_WAIT_TIMEOUT));

Q6_WAIT_TIMEOUT is already in jiffies, and qcom_q6v5_wait_for_start()
hands its argument to wait_for_completion_timeout() as jiffies. Through
msecs_to_jiffies() the wait becomes 5 * HZ milliseconds: 5 s only with
HZ=1000, 0.5 s with HZ=100. qcom_q6v5_wcss.c passes 5 * HZ directly:

	ret = qcom_q6v5_wait_for_start(&wcss->q6v5, 5 * HZ);

so this one can drop the conversion:

	ret = qcom_q6v5_wait_for_start(&wcss->q6, Q6_WAIT_TIMEOUT);

Julius
