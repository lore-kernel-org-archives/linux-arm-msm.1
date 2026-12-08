Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701636;
	b=cP128bb0y1Si+YlWGFoKue2RgS8iL/bixLXfSmUhTZzUrZpFQjNEfKv6YWT8QH+FVQjR
	 rNoIF0YxdrW2Wqwhxeroyfm235JMQdyeUf/KRme990tIjOSVr/s+2yMqHY2bq9KkF9Xyu
	 KFcilQB8mmfXi2tOG6nakEWqPxnbOnBlZNlLIij04CEyTTe1mxUXqh+okJjpoZhb+PtqQ
	 ufT6OvhcFDzqf4GbAfSeAh+XimWsHjdZgFXc4b1MCc3q1LGgIGufhGzbMMjteW/0RStgD
	 8ykB0JkUwx+7bqndh4C9Sib+8PC5fPeKBKFE7fkAelUkjTXebivTJS0CW7mTogC82oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
	b=ERxkZ4+N1ROMBtmNL/UPr5FWSEAFbsKaCjUkjT/QhvNrsgjl+WMz5xaY060Aff7GKBY0
	 QnoV4X0mGPkR/sGwNdEpHnPHdBBMTFCVGuHTHuZDLNuD+AhG2acAGwl85Yr3LR9Xdhh6P
	 wqBr/iBcMOnDzms64Ptd93lynR5e5I4Y/WzW9p2DiS5i0OK7piaZZrV1CjQ+XE4ME4KXM
	 uFRzZk2Gznb1ps0eMYFlfo7KI9dRWwiYqf1hMvWXIh+razSkRiieTE2aEUJJncYlDeOOf
	 2mIoXglYmANgGySAiYNC6qAl2W4zhTsqzcxDKdHjvWg8nVEtVkrwbaCj6CtfRMyVYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l/3dd9mN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JNRkOGeC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9489A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9489A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/3dd9mN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JNRkOGeC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQGJ563800
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 03:47:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=; b=l/3dd9mNMv0WA/tI
	CnQPfZ1+ecj+5GmIC7Hy6sNMhX0lZqj/M6+EGoo0ovsjHuhzgVJMT+oLiZjA7Vg0
	7ZWZChM8SzJDYqad8VUvDkIu/UtaZFBFl+tkyKYU5qfMs6yElQaEnvVXiQKtWPol
	Mkzlj0JwYM0RBejPZ+kOhzLlOs0PpTOy1NsjNN8O5K15KqgHRyAX13aEkKqAbOWA
	ONjq393qWl16q4CComwFhgI2/SoUK2Uf8JC0vYxMhvdNv3D4KV8JIArS5w7yIe0h
	qADfbqYci7AOsfHGfQsVBlLfXdXgrrWXcHXJHXLbPKnqsW5w7ISF+ZrVpiBk+8pA
	qO3jcg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaykv8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:47:14 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so34999075ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701633; x=1797306433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
        b=JNRkOGeCezAgy8jf9SRfTHEwoI0kwBaMt9dAKMflzCS/vbOQgZNNvYu5AFm9slC6lS
         teoRf3JHt+hZW8M21QfLmKYxNwiUmdUT1qT0cejyQT8zPcNy/WzV2b7JEHlN206nOy/a
         lF3jFK41ghSlwX6u4uQZOjATlJr+1BApoFRoKZjrh/Drrja1Zg8rNE9mT2cy50o1utNE
         MC5Cf9zd9riUr9OKBE9eQeX/A1i6xn9v9CXxlRTWKDx4kPwon29cwMFBdRD+qIFsxrVa
         4xUtuw+OOXB5w0nVJmImzK8GhLxpMC1AKghTLYDDGOkAW3YEbIp1NMJC4feJW3hdHN4m
         6fyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701634; x=1797306434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
        b=n2QVY1++YV3RK6XE4O0YNVc/Rt3FozInsHLCRSejGNeTIR823MQvZTk7P+iCKX1yFP
         2jGOW6PXPAtUvuIDZYzvgJKEc8OB9Hpig8gFx+blT3KRIwmdoJrFcnalObt3Ak6jj0Q3
         DgX5haX1cFhPmBfDkdOXnTZ5DQkb2cINS6vwjChF5DKpSzHEAkhV5t8FhdANxChSxGOh
         JmQlglCeXCG6CxK+fDVxG9hPlY19CXc/thE0F+HyI9Rmnj8m0njHK8oJIHkFO0Pof8Fm
         rsNk7+Ed8HOwVR7S4tTNIi3yXc2FitVWaGm1jDXtrRQlo0+CrSMjlV6C3MXyryeOOqUm
         bkLw==
X-Forwarded-Encrypted: i=1; AL+hErGaeVgnzlIbztpZqqWD2LORz+st4kcqJ7oLhqj6BYrkwhDeqzPQ44PmRYjQvrwBTIIPhJyQIrS4gpV5bt50@vger.kernel.org
X-Gm-Message-State: AB4q+uGu33T88BldyiAQqaAwXMIJzM17rsMQdVLmMFUnrEH/uKlrQsaO
	DlU9dkIs24udg5pPYE5kZnGdFf0Y7NkixoLg6RxBIsUCK6V6O1+k5iGBnApmqKi3VTaSqK7mWNc
	AnDl+C6Lurj+wfQoLnHnxG8GkRk21G1AvmE1+xZqqZ1kjYNb0t51nruYlofF31RKakufd
X-Gm-Gg: AZFdTZd+zZCNHjXpuLfwrxh98ybI8zRnL5RbhMV6/eEOA/o/q1zYcsTnnleIO7gBJG5
	+OYpW1RmdnG6+hmNVlX48MHtU3Ov8ZAGMCJ7/bhN43fJsFfCfydp7lwSvZQYK3pBnOtoCk1oyyC
	2KePR8TnmV6p7Dg5gHqfUaE752hxmVs4fMNMppPWGPz1nj3exmHNkky2cYbpuBScm04Zz60/58Q
	Mq4ZF7Wxs3Ob07PgmCpDX3gU3vc2ZFHbAoM7v20IIBpLcUeylmroyltEqmloLmiJQiJ2hxXKPHp
	QZLIi0V5rjbXqJURAD9bmYxpt9WbyGML6s7vcFq6FKPEfYed6G/rbKJ3F9tRUNjHu7vU+Ob1VnP
	fGBuJ5M2QQ9TD3QYpcfF8OzbCgDNKObLiHaPhgpJRNdKMFiSS2hPBpPhCfDGuBkkJctQWgQ3CLO
	9u/E+B
X-Received: by 2002:a17:903:2304:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f1ba12c0b7mr124820565ad.18.1796701633585;
        Mon, 07 Dec 2026 19:47:13 -0800 (PST)
X-Received: by 2002:a17:903:2304:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f1ba12c0b7mr124820135ad.18.1796701633015;
        Mon, 07 Dec 2026 19:47:13 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:12 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:59 +0530
Subject: [PATCH v2 8/9] phy: qcom: usb: Keep the PHY GDSC ON during host
 bus suspend
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX1qmm7fdiOuB1
 EITrA1gB55qr82/y+6rneZ1Z9INKZxSAuYDq+OsW1sSIfYFmG+RFFT65vxBecWmxcJ88pDRWzUG
 tn5fEf5t78r8oE3Af/bDEtTgJb6LLPYvDx+hhafZeOSQw+Fu5Q1cVgclsGOrYJ8sXjM+rRC9ffK
 WKm+/perQNs1Tsfuo1gYLEkM9NF28DBPLy6hkJVYtDj1Ro8oqP8zD+OUTNUe0IkkfnRWGMnHSlj
 SoWyT10ZZhXohjcUV3ZPhQMJdoUX0oZfyMtGDP0Bxuo01wudc/nTcZLMuWBO8oEe/8LyVX4Wj6+
 ErKnPNkgQDiCVS0R/Udql88MWsd4UgHB0MmJ2D5NOjgPS19zyekOzmR8gRuWdUutwERdN7z8XxY
 1lfzbwLvMKpYXkt/Bd3oLFKoQjH9N28Qz/bdf9FRhibL9DD0j1tCn3d/FwVf0SGWgym4yijMblh
 sxKAhLxPIO/uOJUWxWA==
X-Proofpoint-GUID: Ag0_QeCcnmQfD63QjKZzeYCLSCKsLsX9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX8nW5dfDlz5JN
 DioOJFnTM8mZ/964ZaSrcvUJQ39l87E+ikuqQu+yhrqlts17E02171JBO6Ju1GZNRWuwQ9NbeSE
 nwTspxb0A/j70BHkXsKYDsPbRLZzY7M=
X-Proofpoint-ORIG-GUID: Ag0_QeCcnmQfD63QjKZzeYCLSCKsLsX9
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b177dc2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Prashanth K <prashanth.k@oss.qualcomm.com>

Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
so that PHY can resume without losing PHY state.  Allow it to turn off
when init_count is zero, or when set_hwmode_dev() isn't supported.
This allows PHY to consume lesser power when nothing is connected.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6d4a472fedfe8da91fcb0ba4ff4bbab590c0effd..577410515cebca6bbaa633926e490d839f218fde 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -15,6 +15,7 @@
 #include <linux/of_address.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -1506,6 +1507,9 @@ struct qmp_phy_cfg {
 
 	/* Offset from PCS to PCS_USB region */
 	unsigned int pcs_usb_offset;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_usb {
@@ -1956,6 +1960,7 @@ static const struct qmp_phy_cfg glymur_usb3_uniphy_cfg = {
 	.vreg_list		= qmp_phy_vreg_l,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
 	.regs			= qmp_v7_usb3phy_regs_layout,
+	.toggle_gdsc		= true,
 };
 
 static int qmp_usb_serdes_init(struct qmp_usb *qmp)
@@ -2197,14 +2202,24 @@ static void qmp_usb_disable_autonomous_mode(struct qmp_usb *qmp)
 static int __maybe_unused qmp_usb_runtime_suspend(struct device *dev)
 {
 	struct qmp_usb *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->mode);
 
+	dev_pm_genpd_set_hwmode(dev, false);
+
 	if (!qmp->phy_initialized) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
 	}
 
+	/*
+	 * Keep the PHY GDSC ON during suspend, so that phy can resume
+	 * without losing its state after host mode bus suspend.
+	 */
+	if (cfg->toggle_gdsc)
+		dev_pm_genpd_set_hwmode(dev, true);
+
 	qmp_usb_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1

