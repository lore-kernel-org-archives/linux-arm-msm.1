Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489904;
	b=S2+GIz3jIuWTkjtOUNgCAo3Z5uA1TYGZE2gciaKiVlieTK78puKvqRx3nXCl2j+LICDa
	 kKSqUP942F9ow8hAMiPiLx7UElWf/E1iTdwOT8mxRgpiPuIvfew9dnpgQFLgpazisWzIT
	 rplO0LoiEWOkN2JXDtMIKyGE+o76tIvu60gSHMQY6LJkmTy07YGxasGZJV0gUqJ0X15qQ
	 9x1GfQeUKJPI281eNk6pvsWi83vfidRnPufzditrZNuYpVLnr1u7bo++ViWgFlrZRdD1L
	 ZrZ76Di+aSpRYpqcBm8ZSUQfaLV5YfUl5g55fn+1TYIbmP+AxMCmyJgZgP1qLStzwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
	b=RuuxEQjkGRBa6n6q2EBnyVH0pYjC8Mqu7i8wPsiN5SqXxYr8i2+inxt7Z4WsUBjj0uM+
	 EmSmy6Ym7EXgkEbAt38z24vBb8Zfk6bSAqB7HDeqlnvnsNhYuwo2wuPYk1nzpGpP7gJDz
	 NN4TkLCmEbRaTMwA9FtZZCsHQz8TSC2szPGj1pAd6gwuj6hRLIiWHAyi8dwuQpeYZgSJ5
	 X09sognIlaiPHjcEewf3g3w4cj2hcnI4xXx+mamanopZXqpGbY/CWf0tsOwWcgbLt1NVg
	 KtKd+qGBPK3AY+CwUr52LAZs9+eOzxfS2G2ZAWcracMLqTOdK98oaxoTB8TabZrZa6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbxynCU;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9084606A326
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9084606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbxynCU
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56030093250so7476751cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489903; x=1798094703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
        b=tjbxynCUd0PSXyJ9r2WMowJLi0AF8p8nJE9KFIt9iyiS7R8vk/pvRmbSK1ufwA9rZu
         QwrYTju2v5muHFDdLkQudR/1rv4sNu5kycyTYP3kq6r7p9SQqe3qXn+pMBDluCJZNksG
         DcrRxoruGTOdF7XmgC8gID9h9NdOe4w37o0ivVfOtRFnQoYPWmVyjOYj5QSN02UrOLbi
         xpZpdhatPIlS8VJvihsJbRZbWrB+oe1+x7omjmmyV7ee09iv2Du7Rn7SM1JDrv0xXjAI
         n4zLHB99zfspW9wdu+phjR3WKmj9x4jYZwklFnRjGbsXEO/6hddb2NEHXb3IvE+qIsan
         d28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489903; x=1798094703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztdok55MGnFfYwrJ8Qq0gr+XCO1zieIG0ic0/i9olnQ=;
        b=qJh3b36ItMqzzy7YrT5yn7/yOnzQNXbU+gzb8mmyvS8s0YgyMtJADgrCzuHl/sfjFS
         gMzvT3/q76Wns2etOPZRbmae0qVF+l1OhOqp6nV181wkJ87KQUOzp0xSW6GXyEAOgjRV
         o/U+WfU9bHD61oLZygm4xNc6b4tPNOhE+XY3U3OqxDJ1ig5DB2re6wmb/SxeTSZNmjGB
         t8uCxDaKN7gUXkiSYN51nC1rIc4nUNSnauP+FdvsTifCIWlkMwN59O8hyUhU/qhTc6Kx
         vkBWr3yQhnp6iKrhcSwzUzbN1/IcbaiNNeVOpirPAritIjuZngBFqdmNBPvgJCKTF5gn
         UbQw==
X-Forwarded-Encrypted: i=1; AL+hErFUhauVzvu9ksA8omP3H1CoJqH3lir+3G/Hw9V6hhBo8NHaeIhkmef/5JuWJGSFlhVp1y6bmibL4b/hJac1@vger.kernel.org
X-Gm-Message-State: AB4q+uHNpwDu+3ob14oEWTqSzSDlbeN5zKAYZ6w+7wj2coVihn97ABaq
	skqCE8+HhXM7jERmuy+1Z46aN/yybAF5KatSTndUtpqjRH/VFq1wMrgM
X-Gm-Gg: AZFdTZcVTKZkl3vun7+GsCvS6rGp0x88t1phvtstEIjRPc6sfUTS52D4hh5I6d/JmTs
	vNkHSlbnsKJaK/nn606BBdc1UpQLz6ddaIQ1weqzEWuLi7uqz3qrLWHXxXfDc6PIX+FjB5TmGl1
	4Z8chybJC0upxYMFuag/TPON43QVYPJeqdoIT0R1sZiFLYpxTOLJhfBXX/gqfYXluenQsuMb7vW
	8TWxRHzEnbf/o3R8nqbZAcbJsYaKn5IiLnHtYcgCsTS/faTKc8Dzoma7ZN3b3KKGNHZahzMAr32
	ZH5SDrKTE7sfYliRy5WSuOmcBvwH8ogUZ/QcrsJRgSDDqHt0cp8SeSXYcPCSrdGoNTWbRn8F+2O
	XY55W7lmDUIEvqBu8JsSqxAMIpGXoSPIEJqpGcUtEHzJIA3N2rCkuJd57N8yYjXGgnIqj4NDMPR
	6tCx91jxcb6CiwH4hxvuW4QyV7PEzMVWMkCAPt+3aoTepsfYtnJQWkDZxlg1PBakd1ARpaMI7vH
	YlNG5Yz35rD5O1n0U7L5pBbR9U8UMMfqCwRi/7cgvPI93CRchmOzcnC7eH0cdDAVpELPSwkDm1c
	F1nYTHfBJTzPm1jtrPYIUZllLYJR4xbvTj+TrO9xHXsww64TXDqRXN+aLCt7Dq/hQRmDPtqJT3A
	ejmDPqGo=
X-Received: by 2002:a05:622a:5cd:b0:55e:c53e:6b5b with SMTP id d75a77b69052e-56050a1edb1mr12098041cf.19.1797489902738;
        Wed, 16 Dec 2026 22:45:02 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm37542861cf.19.2026.12.16.22.45.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:02 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 2/4] usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
Date: Thu, 17 Dec 2026 11:44:39 +0500
Message-ID: <20261217064441.54496-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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

The driver selects Cable Reset (frame type 1) even when TCPM requests a
Hard Reset. On a Xiaomi Pad 6, an Apple 30 W adapter never cycled VBUS.
TCPM gave up after two attempts and the port stayed at 5 V.

Set TX_CONTROL_FRAME_TYPE_CABLE_RESET only for a Cable Reset. Leave the
field at zero for a Hard Reset.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e076..07eedf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
