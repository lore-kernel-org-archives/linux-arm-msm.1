Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618501;
	b=ajNbGz6TEXjOnc/Ksd+c9MxmQSsEbm9snBh1TLM5t7nG+wCOQL2jSZniCIxvW0xf5vrh
	 pdQLCLFlyuWWx/SSLO9XgYBTzQjR3/5sf/VjhK8qCASec7+uEm/TETX0ph74tJ9AH9o0d
	 prFWvJ7miVRjR9zx8QAczEoyzGTr375gZsvHWezwMd6Hz/N0QVDutWDuhXevI2+wn3deE
	 lb3IIbgMUcEDYPja+KQ2fLTbhqCkR2cm0VGEO4F15LlpyyXVz6VG+wLVs+8jeBayL+TUN
	 JXVZtbCdKOashqM7Kq8/sMlx9Oml8rAbUI4omA++tWyV8CtszCLDvQaV1mMA0vkuj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U2zlEKwytYHrled/40bx8IvfNmrKIAVRUVus09Sfyv8=;
	b=4edMXcrfL+m4lVsvRaQroolNDRdvhe2KK3UD7sxvWM3h2Y2uEbuOa9/neY7B8ZTxWRkh
	 kRjZIXPG8nw6wJNtCwF5UaZGsm39QLICglvurmCoNnw1Gk4fJV+Znzfcq4PB3Bj3sdbDV
	 rNNThXgwwP1km+qL+3KEWTyoQh64xfYLhiObUx5ixEsL8DRK3vzbVuAOChJte0Phj/YDy
	 hq6dIgEuJZlZvpd4zVWmVZgdOHidC1fYRFzWAs8yak4cnwUz7hvoDNwHw2uFhx71kXf3K
	 5dsyfD9R04pFhbN91bnbfSVhIL1xMJfIMY64tuEfMdvmC48IOXwbzZ8fKCxfLNAFnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzvgCUYp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UN0A//Nk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED0160A3819
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 04:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED0160A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TzvgCUYp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UN0A//Nk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746OJd2185506
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 04:41:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=U2zlEKwytYH
	rled/40bx8IvfNmrKIAVRUVus09Sfyv8=; b=TzvgCUYpmC3iMMV1VCCxR+BP8ps
	j4dFBB4QfuefTE6z4yGj5uEP1OD5DThD+ygEuzWw1bK1DK6v41pl7vcy/Lf7Y/5B
	lUidepm8KAkAGNCfgrOKFWRJ1iWVQluQXYiquTWA8cy+pdON2/Ai791ftAuq55gz
	S9YaR2t2Ux7/GlHTmNj565A6PGgfGSRVEKFcg7jUlcYYpGD02htSelr3Pk1dljO+
	glqjqedEi1U9+Glp67UiIbL5cb6wUE0ldsgLCxMEUHZ4Ifp4NS7nqX7m4JgeMre1
	8pYCu6qL4HKl9Y+ofMKKrR92BCPECwk5+rvwtiIe8+3+iOBFSqH7dLQs3lA==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtnje5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:41:39 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8520e83f715so3689799a34.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 20:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618499; x=1797223299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2zlEKwytYHrled/40bx8IvfNmrKIAVRUVus09Sfyv8=;
        b=UN0A//Nkq+txtyul9/fXDiOYRxxejVptIgjc1Qzr7DN04aW3RE7XEGAhlBEeKjPPzR
         lERIx909xMVNqVobetrU1RGiJP+UJ2E+66A2o4GCkcJ6JUTVIb6a/flEYC1BjJxQBJAT
         wOfUo1GoEYrvfJc3J7L310pVmgmFCZyQ2MgCSLGLXLQoCgksvGxQqM+cE4IIi0m34BeV
         uRQiFbCBU5eDz7j2zKvGjqF32nlbGZF1zp/1wqRHnPZJtjlUpXAEpiNJFrWikKLixjK/
         9248oSI7ovQK02IrklWwlt42cCuPrLpYG9Hgmpocq3PCNl0FQNxlTO+cWKSaQUfn3Ddr
         NJtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618499; x=1797223299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2zlEKwytYHrled/40bx8IvfNmrKIAVRUVus09Sfyv8=;
        b=NBN/TEWawKA42MNw8icgoVaWqzxKN1ONxqRmyfkF3Hb0MdeXmBVAoWHxSeOqYaDYvN
         dP/u/pGEd/E1/QnEn9C/zPGozh/tPIES87hxHDt2o2RGxOjZmVW7QH/gFuUiC/Vaz8Ch
         NLnIhXbR5mzjf1BcVt/g9XcuucwYq7t6pm0EYb7S5VXAiCxew2BzMckjJS7YSaAUQkx7
         W0s/wwAXotRmt2jFldw6uJBTvLaTPtTKRkWOAh/TojYLJEZ+0n02SR2BoZcNGJui+Vq8
         DtVMuoMa9N+wMYH3WHlo4I8zdaYhOvgrSuOUVH1bsiJNWW+BP0V5/T4sW2VVhmVjHrF1
         d75w==
X-Gm-Message-State: APuU4Z8xdBs0oFPXkK8InwKVWByqMdR+ldC9bvryH2+fDwFJdjLHpwH6
	yfC0Teb/+a9ihGcZRZXWxjx311gr6nLy19+CKopjy9i5pY5VAfStLykB4WOnssDo1QM1n33wCFB
	eeIYO+hkkKyiyafwckeYkf1DILXyuXbXgt7LaIWOmGOkI+i/wpcZZJwpG7EjR2UbyWVYjLxFpoa
	Le
X-Gm-Gg: AZFdTZeDD746kLbYFg76+uOzZYzvE4RBUd4Hopoo0JqWGheGW20FOnOQtM0qcJaV5wZ
	mlzVbdeYB+KQmMuB4fFDNoY+dqHAoJsUdJW7j6gAqYZol2EsKP4Gr2DDLeaQt+YyzqFz4Yyl4oE
	yaowhWb41KFw/PKrxvzHE7A9DDmNX0Gnbm50OpnDHbcemyBqc7wjXXJvgT3VrhhL6X7lOObAa6q
	zGUH7TxDYW0uw1223T/aJT9YCFwK8WJk24EAH5i7zKVx8v7AKuZP6lJX8Vml42j7M4PJVQwpj00
	Zwdnwvi0gnB8kGvwo+JwB7gSFze+mPs480aRu2A2ChSaI4MsFDHzFx+8VG9PzursO9VrBx7j77b
	K3vwJsAS5VGXaJQAWLTeeVqTfHDlBqDxgE1FGlC0woVGM/WbPw4oM6o7r187LPR5xspWY4vrweL
	sZvPW1A81u1B6SASdiogJxoRdH2Ks=
X-Received: by 2002:a05:6830:640b:b0:862:cbe7:6659 with SMTP id 46e09a7af769-863f8914320mr8296184a34.3.1796618499142;
        Sun, 06 Dec 2026 20:41:39 -0800 (PST)
X-Received: by 2002:a05:6830:640b:b0:862:cbe7:6659 with SMTP id 46e09a7af769-863f8914320mr8296170a34.3.1796618498708;
        Sun, 06 Dec 2026 20:41:38 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:37 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 1/5] usb: misc: qcom_eud: add per-path High-Speed PHY control
Date: Sun,  6 Dec 2026 20:41:25 -0800
Message-Id: <20261207044129.1730979-2-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX0D0maGMhNmCn
 Dt3/jjvuYhdAhFLHhxlEnvgi7TLj9FfL7Z5wB27EpqOrETtLNYlKFeW5Ijy/dpi39RL2uPw3dHy
 ez+4NkDvUNgkwNAr33WIyO0DudXncNHu2ogMRjZlMHC4EmADC7n1S1Z2JMKzStqcE1IpLbvsjA0
 kwKwXzkK4NEisePVUmt+1xWsQma+EAw09DIMQ+8Zc/FBpqoCtP+G5BWSTn/vN4vJEPvplz9hPaQ
 tA3Ul/OOq+LCmEnAsyxpYFGlgOypU4etMc5ut9fPOhsB8EdIQRWgdShAVD66PJ+DXhGzEqmz32L
 xgtVcT7EUgmuJYBN96Kv0ZHOZWDP2djCk9k9NSFWohWJJbNOX47uyZ9gRFdpcsA72dP9YK7FpJw
 itQR65Mh2mTvhiBqYfdEFcqg59c6TmjlIRRXqXERlRVS6TrxEZ0hdhJklazD0/NQ3sWGVor+5oI
 jwZIFAbX/IfeEBTPFqA==
X-Proofpoint-GUID: gjTkIf3xJSRqaBVYwkWPT5c0kQntlqi6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX3yFuoSPomvqe
 viLlVaCUhhBFwUNlWNCiIOQVbRzYPQ1d7TprAEv5cPyfpu7Pe0nzG2OyLO7yNuVkCpLuRYxXr31
 nGMZZuojWFyFesivHLqFDF3JB9/whf8=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b163903 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Z6hguNbCQxlk4V3dROcA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: gjTkIf3xJSRqaBVYwkWPT5c0kQntlqi6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD hardware can support multiple High-Speed USB paths, each routed
through its own PHY. The active path is selected in hardware via the
EUD_PORT_SEL register. As a High-Speed hub, EUD requires access to
the High-Speed PHY associated with the active path. To support this
multi-path capability, the driver must manage PHY resources on a
per-path basis, ensuring that the PHY for the currently selected
path is properly initialized and powered.

This patch restructures the driver to implement per-path PHY management.
The driver now powers the appropriate PHY based on the selected and
enabled UTMI path, ensuring correct operation when EUD is enabled.

Historically, EUD appeared to work on single-path systems because the
USB controller kept the PHY initialized. However, EUD is designed to
operate independently of the USB controller and therefore requires
explicit PHY control for proper operation.

Reviewed-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 Documentation/ABI/testing/sysfs-driver-eud |   3 +-
 drivers/usb/misc/qcom_eud.c                | 130 ++++++++++++++++++++-
 2 files changed, 131 insertions(+), 2 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-eud b/Documentation/ABI/testing/sysfs-driver-eud
index fb927a003596..f20b82b5a38a 100644
--- a/Documentation/ABI/testing/sysfs-driver-eud
+++ b/Documentation/ABI/testing/sysfs-driver-eud
@@ -20,7 +20,8 @@ Description:
 		  primary   - Primary USB port
 		  secondary - Secondary USB port
 
-		Writing any other value returns -EINVAL.
+		Writing any other value returns -EINVAL. Writing a port
+		not supported on the current platform returns -EOPNOTSUPP.
 
 		The attribute is writable only while EUD is disabled.
 		Writing it while EUD is enabled returns -EBUSY. Reading
diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index fde2eeaf6664..ce7469aa21b3 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -12,6 +12,8 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/of_graph.h>
+#include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
@@ -41,31 +43,89 @@ static const char * const eud_port_names[] = {
 	"secondary",
 };
 
+struct eud_path {
+	struct eud_chip		*chip;
+	struct phy		*phy;
+	u8			num;
+};
+
 struct eud_chip {
 	struct device			*dev;
 	struct usb_role_switch		*role_sw;
 	void __iomem			*base;
+	struct eud_path			*paths[EUD_MAX_PORTS];
 	phys_addr_t			mode_mgr;
 	phys_addr_t			tcsr_check;
 	unsigned int			int_status;
 	int				irq;
 	bool				enabled;
 	bool				usb_attached;
+	bool				phy_enabled;
 	u8				port_idx;
 };
 
+static int eud_phy_enable(struct eud_chip *chip)
+{
+	struct phy *phy;
+	int ret;
+
+	if (chip->phy_enabled)
+		return 0;
+
+	phy = chip->paths[chip->port_idx]->phy;
+
+	ret = phy_init(phy);
+	if (ret) {
+		dev_err(chip->dev, "Failed to initialize USB2 PHY for port %u: %d\n",
+			chip->port_idx, ret);
+		return ret;
+	}
+
+	ret = phy_power_on(phy);
+	if (ret) {
+		dev_err(chip->dev, "Failed to power on USB2 PHY for port %u: %d\n",
+			chip->port_idx, ret);
+		phy_exit(phy);
+		return ret;
+	}
+
+	chip->phy_enabled = true;
+
+	return 0;
+}
+
+static void eud_phy_disable(struct eud_chip *chip)
+{
+	struct phy *phy;
+
+	if (!chip->phy_enabled)
+		return;
+
+	phy = chip->paths[chip->port_idx]->phy;
+
+	phy_power_off(phy);
+	phy_exit(phy);
+	chip->phy_enabled = false;
+}
+
 static int enable_eud(struct eud_chip *priv)
 {
 	int ret;
 
+	ret = eud_phy_enable(priv);
+	if (ret)
+		return ret;
+
 	/*
 	 * On QCM2290 the boot firmware sets the TCSR check register before
 	 * EUD_EN2; without it the mode manager ignores the enable.
 	 */
 	if (priv->tcsr_check) {
 		ret = qcom_scm_io_writel(priv->tcsr_check, 1);
-		if (ret)
+		if (ret) {
+			eud_phy_disable(priv);
 			return ret;
+		}
 	}
 
 	ret = qcom_scm_io_writel(priv->mode_mgr + EUD_REG_EUD_EN2, 1);
@@ -73,6 +133,7 @@ static int enable_eud(struct eud_chip *priv)
 		/* The enable was refused: do not leave the check register set */
 		if (priv->tcsr_check)
 			qcom_scm_io_writel(priv->tcsr_check, 0);
+		eud_phy_disable(priv);
 		return ret;
 	}
 
@@ -95,6 +156,8 @@ static int disable_eud(struct eud_chip *priv)
 		qcom_scm_io_writel(priv->tcsr_check, 0);
 
 	writel(0, priv->base + EUD_REG_CSR_EUD_EN);
+	eud_phy_disable(priv);
+
 	return 0;
 }
 
@@ -152,6 +215,10 @@ static ssize_t port_store(struct device *dev, struct device_attribute *attr,
 	if (port < 0)
 		return port;
 
+	/* Check if the corresponding path is available */
+	if (!chip->paths[port])
+		return -EOPNOTSUPP;
+
 	/* Port selection must be done before enabling EUD */
 	if (chip->enabled)
 		return -EBUSY;
@@ -279,8 +346,54 @@ static int eud_find_tcsr_check(struct eud_chip *chip)
 	return 0;
 }
 
+static int eud_init_path(struct eud_chip *chip, struct device_node *np)
+{
+	struct device_node *controller_node;
+	struct eud_path *path;
+	u32 path_num;
+	int ret;
+
+	ret = of_property_read_u32(np, "reg", &path_num);
+	if (ret) {
+		/* Legacy DT uses 'ports' node without 'reg' property; treat as path 0 */
+		if (of_node_name_eq(np, "ports"))
+			path_num = 0;
+		else
+			return dev_err_probe(chip->dev, ret, "unexpected child node '%s'\n",
+					     np->name);
+	}
+
+	if (path_num >= EUD_MAX_PORTS)
+		return dev_err_probe(chip->dev, -EINVAL, "invalid path number: %u (max %d)\n",
+				     path_num, EUD_MAX_PORTS - 1);
+
+	path = devm_kzalloc(chip->dev, sizeof(*path), GFP_KERNEL);
+	if (!path)
+		return -ENOMEM;
+
+	path->chip = chip;
+	path->num = path_num;
+
+	controller_node = of_graph_get_remote_node(np, 0, -1);
+	if (!controller_node)
+		return dev_err_probe(chip->dev, -ENODEV,
+				     "failed to get controller node for path %u\n", path_num);
+
+	path->phy = devm_of_phy_get_by_index(chip->dev, controller_node, 0);
+	of_node_put(controller_node);
+
+	if (IS_ERR(path->phy))
+		return dev_err_probe(chip->dev, PTR_ERR(path->phy),
+				     "failed to get PHY for path %d\n", path_num);
+
+	chip->paths[path_num] = path;
+
+	return 0;
+}
+
 static int eud_probe(struct platform_device *pdev)
 {
+	struct device_node *np = pdev->dev.of_node;
 	struct eud_chip *chip;
 	struct resource *res;
 	int ret;
@@ -313,7 +426,22 @@ static int eud_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	for_each_child_of_node_scoped(np, child) {
+		ret = eud_init_path(chip, child);
+		if (ret)
+			return ret;
+	}
+
+	/* Primary path is mandatory. Secondary is optional */
+	if (!chip->paths[0])
+		return dev_err_probe(chip->dev, -ENODEV, "primary path not found\n");
+
 	chip->port_idx = readl(chip->base + EUD_REG_PORT_SEL) & EUD_PORT_SEL_MASK;
+	if (!chip->paths[chip->port_idx]) {
+		dev_info(chip->dev, "secondary path not available, falling back to primary\n");
+		chip->port_idx = 0;
+		writel(chip->port_idx, chip->base + EUD_REG_PORT_SEL);
+	}
 
 	chip->irq = platform_get_irq(pdev, 0);
 	if (chip->irq < 0)
-- 
2.34.1

