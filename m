Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627819;
	b=GR304+6UH4aE952fcK9oLQ5hSk/vaKLPWslsjJ7ta+/AYABB4reMAfedxH8fp8wspQaS
	 7ZVLBdLpSLPBUKZFCOTNUhtHYwjXnO3/fnO4b+1BlWlCIlKtJHyYXC/FBOAQNRm9jrywm
	 FwXT5rndiYGsv1YQWQzj4Pb/ZyHN1jRvMrhP09zLGlsSgkq4HP9XxyFBaVpQd5sdMLk7b
	 KsRPs0SxkIjuwoeRQMHe0628g660jmYAspy1gT59Pz4YaaSiMi8KeHdEB5W8wJTrFnoH2
	 HzE3L2i4XKpmKWjqkvJsHF5Xdq6kK8QAdBlDfCcgR3XwD2o3S4tNWD9FtAJwJnkx9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SUeAnHy3v7F3F7Apy9zOGZUu4ktXwXAuhpoyCSIgw7Y=;
	b=cb4c3Y7/EcEmrOwaXte+2sITwKQnDoViEy4H9jk0vI4gespuprxJnT1fsoUeQWnByOzj
	 DK4LXIMhwjxckJPYZOwZYTSMElB3nvs6WlUFQ5j4v+oU7HGOmu6wS3dkwW3Df65GUzeS3
	 1BRvul3O900UOV6Bvt2OQQL3bydCjJ2EOcUfozmMlM1XINogSQb7/Xdw+GQrk+TbHq9GN
	 BxprHtill9OCRUuIfQ9P472IqXrsk3PlchK14ylavQeLmDFvapoNC0j+V/0lgjiCCOQwr
	 Jy+B8BitdoI/Eex26bYjhgAwzjJCBMRDq5KUJWc7w2suSTOBER/1YqHYBTUx6kEvwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUCtnfNs;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBC0606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBC0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUCtnfNs
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c59a1620ef2so1147603366b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627817; x=1799232617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SUeAnHy3v7F3F7Apy9zOGZUu4ktXwXAuhpoyCSIgw7Y=;
        b=rUCtnfNsX8KUpoORF72eWWY4tWN99mOiG0JvAalp3thX62WgoBsNgIEjrNkzDqYMNp
         yaBnMngeElSV0SkjO0fbZB2hPCT177TdybShRCrKrXTL0pJQ8UFZz5JYGq4oA9eb1RRc
         XGAjrk/mvhZ3xaLNpVU87gDBc+rj2D6hTPiyzPBAQAh77vir57lVfvEH/z+irFdKUsxe
         MFBZbA3vQladn/csqf5D/xkLmlQ9z3VJvLjJ8BKa9Z+XyQ+3VHNW4nRXaKiOug5NetxX
         KIb6Rn+Q/GZEMHXCZ2kLOGOMZM3sejPVlqW/70/qFc9lX2U3OU2eXDErYvm0HX4XRVpP
         kamQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627817; x=1799232617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SUeAnHy3v7F3F7Apy9zOGZUu4ktXwXAuhpoyCSIgw7Y=;
        b=R772eHjiFuiXY/plSRJZ3DBKMjayXlV7b0aQu2NGVmtfRAAqtfhoe8x2Wq8iUX6iQ+
         5Sg87EIx9TxlGgjivt0oYbjC7iFAviFJrv3ItLU3KW8M4UJfH8t082sPiTfHj990Sxnt
         xMZvEfTrAacdFtZOHjdxD210DGJ3A4gRuz556iYVtFo9T4UWL0xYCjfRSkNNmZ2y93Hx
         W6vVys3/lDGuvJWpsp6D0tFwwQ3C5uDLc4gOo2oTdGsT9De1PiqWz2DisZ2ZTEFvPWgh
         eNinvKNFmMRD1+21rsKtAOhi+0mCoVGDmS94mkgRTrxuuPw6PKLOI3SBG4d7ea69i5i0
         JWrQ==
X-Forwarded-Encrypted: i=1; AL+hErFERHPKse1cK0wKiJbLMeM+SLw/Jsa7vBDPgG0Pew+K7gyHIAtk2K3aAkVH5ubi8sOgpbKGVvv2XGVbg8/O@vger.kernel.org
X-Gm-Message-State: AB4q+uGR+EDbJks/UFAbADRpz6cyYXZvKHnEfzjPViXqiKcjia8IuYIK
	B/T69OkNNXh1WpLAG5LCOZa8/XzuGhLOZhisLQ0SGzgqaNMtxFKu+7Yw
X-Gm-Gg: AZFdTZdV2kBZhKPzxSEacxzw3pydKFkEtj3jPs/WLINXTjQCqT7jo3Y3zGNZ3+/uuwU
	bm5JHPstrfnFknquF2itJcp6Mh/BgI8h2IG+wpnzNnQ84h7yvVJLPCXS4JrDYHsvyqRVnSFcYc+
	0GY674+TsBO6mW5kYWNC01VV//XPhPsQ+DOra9FvFWc2PvsDUbY8TEyF8bQmTbZeDN6MppW3gga
	pKX/yXIr7EieuGUfEvhgjsT+aQiXm5LhHeH8T8ZSouWsIPyFs1nVmW8mWWNAxqXTeuBkLD+piTJ
	sBVV1EjtyPUAZwtkKFwEE4xrEbVStz/VB9dVQKbcZPY1JeMUt5jRvx5WzKVxLTuGgruFYyO9waL
	oMr/SNoK6IqQPpJGLaIlORozhn7Xh7HKmnOLHcUfvQe1W8GoBtgI+6oArDCBlmTEMP0fDzszXmm
	7enjO14FQyuuyDq69CyzJbC52PI3w6/tLTdKzrDpn9Ra60/6XRWNKHb8qmy8CL9zcmuRB3mXhWL
	u2tU5qD/u2FPZfnSrW4GB3gIsOOaZiYoFiZ59/m67f4PZ50vt6GhjzCCRFehzaaljcPKb045mdv
	UTZfwhr4n+ctBf7UUgveLicMc9MchJ7QvX+lJNWvsNOvPQaHEUEANQYECULo4FjwXiiuy/93wak
	CPLZErPs=
X-Received: by 2002:a17:907:7b9d:b0:c55:fcb3:abd0 with SMTP id a640c23a62f3a-c59ea7f8d0dmr1580900566b.27.1798627817095;
        Wed, 30 Dec 2026 02:50:17 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939997266b.55.2026.12.30.02.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:16 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 3/6] usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
Date: Wed, 30 Dec 2026 15:49:57 +0500
Message-ID: <20261230120000.62001-4-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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

After correcting the Hard Reset frame type on a Xiaomi Pad 6, I saw an
Apple 30 W adapter cycle VBUS 47 times in about 70 seconds.

When the adapter drops VBUS during a Hard Reset, the PM8150B clears
CC_ATTACHED. The driver then reports both CC pins open and TCPM resets
its Hard Reset retry counter on detach.

Set EXIT_SNK_BASED_ON_CC so the PM8150B checks CC for detach while
acting as a sink.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index b5d9ef4..a70427f 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -652,6 +652,8 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 
 	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
 	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/* Use CC for detach because VBUS drops during a Hard Reset. */
+	mask |= EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
-- 
2.50.1
