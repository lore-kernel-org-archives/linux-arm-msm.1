Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960024;
	b=v41DBzsWk17zIi8tm5oD3IOcmffU567fQG2a5BqN3WhVDJLUYun59l7VltEMGeiWfmSa
	 fTmS3Nzctl0C71EeQ9QoUr2Vg+abgfVGoZSAxjd7HI6j0NP6ieH23zFXoCBoqIoz0Rymf
	 mPVn8O1OeHA4b3vCnts6ZXmj0TdAD3Q8BjBqLRCJZqYCkD9B4Dr3ZS9hFmtxTC7Wbad6P
	 aKnZ4p8xlu5xevAZOjWZ6R/f3AnntoejzXCwKXf3aPT+98ybZY5upmo5cDAANdVXAqQC6
	 WS8GuMaNFReWTGI67UqhJkoos/MkVHLTBqIvOO4hm3yDsa4xmaDhGcVyE0spuTkNLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
	b=E0cd54eEZwB2kGDCuGg4MLGPG0EI7UHr0kx59rzHxvr6CUUMvtWpnpmmGE8Xr/6AGJh2
	 Apiq0dlxPiZZJX+S92RO+d3pgNY/SQQ8sUV0F1xbv+xZXSjBwlCi3IJAMKfhlH61yA4lB
	 MamtMAhVvAyLOKN+6gdukpBguLIZFIXVqCwTdxoZ+j1MaLmtTaNzVNwARXSF7YxIKsAJY
	 FA7gOOLolH3CqR+osOuw/dtnYFboZG9114zkqHxwuui4M3RtNVnZrWWvWvTjVg3e+h+Oq
	 dCNksvBYOsMdw8NS/QPHgd4x1/Z0POe7ZasxAg1OuoeNarZDJnohrUXCyRlWiF6HLhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B972D606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B972D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so75532695e9.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960022; x=1796564822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=fmLFxkBIYhhrokpLnaGTbzBBxey0IyV6zcSblmVmLjQ4M+bEoRnNwpRSmkiUPg8H4e
         S+sk55nxUieQRif2QbXkgrfjPQhVpTf/VI3H8s3rljuwzLPW71GGQuBuAHsSUKwsUmqp
         cvhxQlBKVYm2/jgZyLWf38ndRsB+kYABvtHCuaEOpI5smL5EACBn3Xn8D0ClwyXs4EEO
         xpR5Aac4XIRTMoCQ2ZH14zxXNYfquWiQo3EiI6wLH9W90/MVNWE3oQDoj3mR2A1zS2qv
         zzXn4xrGLi2cTjWuoSCkDV0+QzbeBRq4akYRjRvcpSLdVR4K2/S5o+yWD3h1xNZUCgVE
         C3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960022; x=1796564822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=FXGAAZDe4OtBRUSZujwx1pZCepTchEBNAnNW92QpWyy8Z3Tg3IhZoMT3mDeQTu6rl7
         WdvGbgLKL4+ug1odfHT9qnZuU2zXYdVIBZ+PdgRw4gb8iVJthnzHIbqinHU4INhwbe9W
         2/uhOVqiRtT6L6iMok92ID2uNS5D5jF1jhiARMxgYTBgX8K7o2jlNAA9hYv9RvcyxSgA
         unhBuawy07b5PBwUqz597Bxz3FbLEw1+p7GZlm44qHOyw8eyv1PG/2DLqQnqytxMb3Sk
         aZMdvGCHX4+ADUKfFE/7Sd/uW7h4s3+M6reQkoIy5hsJsB1srqodd4HmAIR8DGnt4j14
         zqyQ==
X-Forwarded-Encrypted: i=1; AL+hErGzk/SXGCsKANdu7DATocCWHw+TbEJFJsoyckwZTFcpsmZeyTK1iQmwxKF14zsVPL+dMIZnqn1WOMLBSepV@vger.kernel.org
X-Gm-Message-State: APuU4Z8L8y+rVncTVREh5549ZMAE4/ISQTXNMzC5L0Q+dr+qX0Ge5xxv
	2Fn0ZDP3mwu77qVuIS8zGPUOOKg+R/3gugk4CLivYkdH9hAqH6FVxY1awDi6AKIDeGE=
X-Gm-Gg: AZFdTZel8c8ymlvE3R1GeBtx4cWKwLt49hbxvL8v0Qcz4DH0beMd1fAMur91P7EerUQ
	ymFlr2c39hwxVqa5ksr0zqyq+B1oSNRIe8oqZ4z0L8CBrqTmb4r5Gts6/nOxcBrVvHbGvk6T9Kf
	yIIouE4bDE3ESapeVPVlo5G1+F7K9N0O735M6zbccL15Rn9yfJ7xyr3WIHXm7WPZH/2ZBFrs6EM
	h8Jk3CZ5n1mf6t6iyBf1ny/sOvnEmT2RJwNN/Ev7RdfgEBif1JBjHZ8i8fUILsQ+LN2HYdBInR/
	pCqmOgoWB/HGYFCroabsDHugVTtCy38eXalcunzmh4kqQsrAVk6vNSFZTGw6JufpzGlnp8ktHrx
	6Qha8uiYqHvulD83PHXNN3vvGnVJvXXw7CKPmbOZncmunjgmXj7jTN3PayfNk3G5pULD2XUwWsq
	mb3MXoh84TD115MMcD3vnAJ56l2Ch9Jxxr3EIl2Zcj1ncD2RDerxXLcclxa77zksaAyk+NF7rv6
	auv/Yc8/IjsH9R+uCiOeuAJ5LRJ/IBq0jDFRxyKERjNQOXpDGRcSowp5bQ86k4TYv7H7bPoUM0E
	/d6FURdzxZYzB+hEfVQJTxSHnOl4/5B/6n8WD7PvRlf5zqNpTKbFIkFY
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr647406115e9.0.1795960022039;
        Sun, 29 Nov 2026 05:47:02 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm891116685e9.3.2026.11.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:01 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Sun, 29 Nov 2026 15:44:40 +0200
Message-ID: <20261129134442.579-5-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 053571027182..a0e28ec715bd 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -462,6 +463,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
