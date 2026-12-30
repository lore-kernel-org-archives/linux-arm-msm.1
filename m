Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627811;
	b=jO9jBpFtVdiy5Wo63K3izWNBdPiY0101CwwYVtnM9mwvV0/oBJd4yhTOjiB23YzzEwlF
	 o7fu/M0WR/dr9aoDXvfBG1w25B5fIin5FoDHtZ+YuE3DN2onjxoXXlmqyM+Kh5lldNWsl
	 aUSTt0UGH1oydSRYDPsVTrW2uU6VLswFspv7C2fEhpRQyPEfgl4eCIFMDDtTJR2jtaVoh
	 p+ykwSl/wDb3I5GG2YCpzattdbG+kSqkglWnvmix15K+zhRfNL1WnegReBRum4qwW6sKT
	 nbMk7LIQqqArN2XCWrIvucgC+lQPKiAQir8KhfqeSHPbDD/x5g1qqDtfGID9lPcX+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQgQERgv5ny7m8sObzk8PLZ0ryxqPyiof6K4CHUSeL4=;
	b=0UuLhahsG78TdgOKIeSuLuZyAcAUwJnjFCreB0xf6nN4FX3fJrnukTwfHlCOKxYoBJPG
	 gqOgkyj6eXOQqLz5rC3kGlpJdcXZyy8HXBtUIrDyR0V/vIp+HRY+an16k7COHsuQN8MBz
	 UK/jGruUTcU8L4QEYGu+q/uOMSihXa4yfrLSCnU3SDX1aIkprf+dZCEcvRfhnIP4GuR4Y
	 CJh/Z6u3R1B8pJyBDYEHqBHeOqRYCK9WCx7ZZlMFsM9360b5/VlK6o5RYpZw+YIjqYRs4
	 3BCVgIIRpeoYBWjHkQ5WmELuKFMGlEkGIW6laPOVELBZLa431hFBH5J4eKfdSJcuZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdEZjN0N;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB82606A689
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB82606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LdEZjN0N
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1004583766b.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627809; x=1799232609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oQgQERgv5ny7m8sObzk8PLZ0ryxqPyiof6K4CHUSeL4=;
        b=LdEZjN0NT8co1ReTXt7fHab51CF/slurAtU+0ktw0xshZ8lWOeV/Dc64Q0YrIUYU2W
         PuB/7kYxN0SCxssH0l4AW/7+o98MYb57UrqSnFytafo/DNgnhNS9V/6FzFtjJkd5BYJ+
         MfIvPTQPZQkQPnFJUT+5U06P9qQLTmVkzuNFLOy3dk7//wBn0KWGLKFFlwKRKXwKWYxi
         HsLIgcpR1rd24HrSKuEpJULFkO60VUjCFn0OJPkPQM05ijRBlilcSXEhRnlWPbgS4Lgd
         EVzGzPXZ6UCwLWak0plz9o9kU5YeITdMNaK4c/5405IljCgv/lkhxiE7IMaPLTBgvtic
         Ndeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627809; x=1799232609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oQgQERgv5ny7m8sObzk8PLZ0ryxqPyiof6K4CHUSeL4=;
        b=x2ZAWV77CpRqju0VcofklT3kKj1Dgz06yiPCYUBaNEHLOcpmOvt5vaTR3nH82cveK3
         /OIBVFSmJeHjoY3YZF5sd86wW/FpDBiOpWQK6vg7rpX3m9VKNtvAxRncoP2WsGQq4piP
         cs0QY3lm8RKm2xbVu8PzsjAlA2NlTKjyBZIOdT6O7KYKk7GQLSRD6ex42sv2zvuxSDyA
         KvAi1ClwLHMiKCEuPeTyAmtCm6eh+FDNIc3rqzwL6tqLai99GdWjhFkIAdsbdNflLsUS
         HOx2BEoso2rk73k6g9TF8t3CeXsz2VtGxePHmQClDkhNVeE15E7gKYG71jO2FvMMmH2j
         quqg==
X-Forwarded-Encrypted: i=1; AL+hErEDj3bzM7hMw2M44uGa4CycuoI8IEteHE5u6hXdM6pkH2XMhiMNGuFqln1qoPkNl0vTHZM6QgD/BF3hrk0d@vger.kernel.org
X-Gm-Message-State: AB4q+uHw9U+EhUGH+KFE4YZGwukWEtWd4eDQIg7LiLh3IIpMwRZmS0wU
	NIbJ4fu1U+WttWLP8/HIPFDrUhlplnSJAzB4JzfELnvzWutNPVosl5Ej
X-Gm-Gg: AZFdTZdiflttukKUjXwHWxRMlrB+O98QCb3ug5kXINvqU/gCLVnojfaRfvwZgEwJXIE
	GOP5CYmrJvocrkiCshsuN7ghLENfVlaMqdrek7k279NRUHSoBGYIrE3fSniV5ix9PohidP6VoXi
	6UG4N47BSnWCPTZSHMrmQotMRA6e3LsrD6xHN8g8KFVmgfN47rIND50Wj9DY52iFuOsLGnHHysx
	66ewJGhRiWd3r4iP11dtKskf6Z2a9uOkl+sN4yVX/kCPhTy5On3WwEzwgsMpgib/I0EyoACMNBZ
	fT8H7cAtMCwd6gJ61UA9eAZtAIaNd9i0YXj0LYRzeN7rLePtDAOEvkHl3IMyJhWo8214zD4PIfs
	NNQRuxqrGAINEHjS0xIIucTj5BWCwOBkfiugF//1BMsb5LPNwPPLa75rmf8woHkdK+48qzskMls
	IWEr/FkdD9V2UGjVZekkwVgHGaGM0BcY3RTIwmUYi3vk9aOUlpQj5roNfptV+mFq5w+xc8/FV/g
	1mUIJWQmPmwtlstmA7ZjM9oYxRz6h83Ntn42DOTFbpZsPue6yzW1T2H7oGOE7e2ZD1fVk3fn7oG
	ebVZpMytecASg5W4QOkYX4GMfYXFQTFkW5SV6Bk5eo0jJ9/8EAdHapvWwYV/N7nQcF6zQ2VZPof
	DHJ0JB4WrZOgUBbDImJQ+3ptjezk=
X-Received: by 2002:a17:906:c10d:b0:c50:475d:980e with SMTP id a640c23a62f3a-c59ea82e680mr1467033766b.38.1798627808981;
        Wed, 30 Dec 2026 02:50:08 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f6e3sm977773866b.8.2026.12.30.02.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:08 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 1/6] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Wed, 30 Dec 2026 15:49:55 +0500
Message-ID: <20261230120000.62001-2-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6, TCPM can wait for VBUS instead of powering a USB-C
hub. Before CC debounce completes, the PM8150B can report zero in
SNK_STATUS, which the driver interprets as default Rp.

CC_ATTACHED can also stay set on unplug. While debounce is incomplete,
check the PMIC's attach state and report open only if it indicates a
disconnect. Otherwise return -EBUSY so TCPM keeps its last CC reading.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3..ea2376e 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -388,6 +388,19 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	if (!attached)
 		goto done;
 
+	if (!(misc & TYPEC_DEBOUNCE_DONE)) {
+		/* CC_ATTACHED can still be set after unplug. */
+		ret = regmap_read(pmic_typec_port->regmap,
+				  pmic_typec_port->base + TYPEC_STATE_MACHINE_STATUS_REG,
+				  &val);
+		if (ret)
+			return ret;
+		if (val & TYPEC_ATTACH_DETACH_STATE)
+			return -EBUSY;
+
+		goto done;
+	}
+
 	if (misc & SNK_SRC_MODE) {
 		ret = regmap_read(pmic_typec_port->regmap,
 				  pmic_typec_port->base + TYPEC_SRC_STATUS_REG,
-- 
2.50.1
