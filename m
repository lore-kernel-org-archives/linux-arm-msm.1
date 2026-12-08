Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701628;
	b=HKND4mnKIO9GLn36vgqSe64ddriHBD9aZc6N7x6g7pwrjzFGd7JvTlzHo8S862NCMPbX
	 +JhvwURIUN4ebiLEpg2Bv+Mg7KUBiNFh7W/XKQCvcQQ9Nb2mmRnPyroGIu6e5CFxsAjTX
	 SOCns92+uBmQ11z14oDsOujUhugLX6VOyeLj7h0mhBw5A6QrxVnRnGTQQ/D1rft3jSwWs
	 6KNNADjKP1/TXbJLu7mYctZ1hiS/aUPTL3X0LVlZwYCE0d+Vvx1X1HYoedn33EFG9iviZ
	 EUfqF5117nmHHPDAcVTR6yBGsn5sNL1/ZaJoxfuuxykgGt+hZWfhT+hXFwO1EHS0PVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
	b=qH50QMs5UTnhtzqhXuFW4yGxkCGQ3tuIfSUheZqpGZuv8ZUugqOsIDgnfQDk+Xxt/e68
	 tso1XJl/JPLZZDI5i8eZ+s+gjPUJtzIiFKZ6wNplmiMWHJ4lmzt+quLGksCV/b3haqBIi
	 22bTiOLWKEmU/azuwyzpv5KuY5A7rUEGmXsQurS0F2tJagqbjpMYYrToBlbM63Bl5x8kn
	 czCEor4TAyY3jgKJwGDDwe8/yAZ27phrALXx5LjHmkboB7o5G5e/NUK9bZ0uqP2W8I848
	 0mV5NjYskL1CBX+LHNZg5dnoYHv6zb9suCpFZb5K3Ql60lMJvT8NGtqvO2BqNaLOEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AsUp/aNm";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B002B606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 03:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B002B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AsUp/aNm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWLs2547762
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 03:47:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=; b=U1Q3q7jyhaPvq4b9
	vwtE5HHyeNvG0oVceMHCQrxvZoUP2mj16VvRYyqLh0/eXleQVICjU5LHsagjurdJ
	WpseOcs5NvNXJAvi9E+J8gEkeS3boklfC10m+W2gv22+H7l2zeWnbILi1bmPVk71
	aiyprpXldyFnPCM5jCmn/9UHbhEIwRYIJiylwu2C+mKKgRAn68OryWc8YhmHuYhc
	IEVWfrczr4NIJ7H8ezOPkdqp5fchczrnmrpcT8jN6YWpBkFIhIwiCCwSSQKC17FP
	XMF0DsW9Gbg3cLuEL7tlFaIeQTPiyEk45EVKpRwx7avRqCzChmEJdWXPwxbAAHr1
	qFHPLg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j39qh5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:47:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso51373405ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701625; x=1797306425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=AsUp/aNmgc5Q9T9yeXgXlrQK+GTrN0p8gofQJXsbU2zSaSSLr9M13ULfLmOdGk3Xv4
         AP4Kz/w936zNHh6bnNZptsc6+EssoFZe6GhU5L+G6z9h2jwK5t2iSuOWnY7Krx1JVDi5
         LUh0wz3S5JWNuMo8vzEu1eOkgh0kjwO6xYeizZCHS9sMIUYJjxSJ7O1Bjjkh5RZF6yGD
         R/wNDonNXWJWQ5aQm7ohBw6tfLxj/iB8pHkaGRdzKJxCtrc96kSLWRooxaiDYdOtpl2p
         28wO2fmqiT+Q8YgRKikGJUqtdw14hANKiVnAKRdvdaVvyCZB0QVoJN+D5TpHKmAaxHTg
         odMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701625; x=1797306425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=TGLbDCJmG9hduByOipyYOM1wwseNDogh232J0gOGPsOJshvEIHG0KzeS/76sKW0BTQ
         FFJwgv2iljugSQ5HiY48r5b4hV4ImXcHLDgCqR7s6Zf7r4cZPShyDTw6bMtNxYBZNdk9
         HmI63BKFHNpCkr4gXVnryweTQH/NmCdi9Hxz/LN3KL4p5T30H3mPaQh2NyeFlWsSiFDx
         bv1csXZygmqSPB1UNHQTh4Jk/eK6xgviaWyy8jyzZdvmSk/p3qYcuTnXs2btDVAQ+/3M
         3hm3LFvJ6Gj9X492VLC84hsDSIzp3XnQTmzQiiXaG4t3sVIv1hRymqhKEUT3M81YVU4T
         ORJA==
X-Forwarded-Encrypted: i=1; AL+hErFTRPgP1dLQ6PLjQpVKe4dL+bNhuiRj/SRu5bPFyI4A5o+7ZX8/nDZUq0v29Ja+0RGOomT90OzTMmaSfanr@vger.kernel.org
X-Gm-Message-State: AB4q+uG6777TpbJiYtqpcUHhICdE2idh7Oi0bZBtOA5trshT1b20NdL9
	JYgRjEUIcNIQFRkGBI2af/c5Gj+JS/lRN8BmLjpUEFxTo4G1oTCmNqXxvP1miibbMXWHZ8eRNm1
	nRP4lM/Z0/tZgGoC0YEP3o3fVEVmZyuWdXsM1YorjBiHf1FUDcKDgx192lje3ea4nYhZu
X-Gm-Gg: AZFdTZdI3f/gK5OJaXVUT5/g4P/t21ZBFnQaYeXM58BMdX27at/5g5vmIgkO8Cz9Yf9
	wRq+jgoBvjubMpeWH5M1ut8kYxVvKkYB3Xb7bEb4yNDqFi6YsNdTvF047HvS4UB7iC9YZXm49IA
	iVmjDW3mEnD8zy1/Fldi+mnR5d+EbP/AzIzBfwNupSTH7QGuqVJWmh2ZlTmavRq+/Kf/yj6wuHP
	KBZK6KH/Ry3O/j1zpJ9KNThF283bP1+Kg6eG1pl3Gh8JD4wiVB78ifmNFUkmuCqT/Zsxh78LUTI
	Yb7xkbtk7GXqPzhVNxrulMnedgJz47pYafu4FJxXaB+xBWaLBdYGJSWO/VDyLU1fY6imDMWMRmO
	P07acxhLHbD3bEdJkONPKGOlvu2RNNs/LqQSmcxE3JcuNi8MTUUALfSDBUMxv88vRLGvLTAouIA
	FaJdt/
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113521345ad.55.1796701625569;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113520885ad.55.1796701625062;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:58 +0530
Subject: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX8rMjsu7fdV9u
 pkyhUSnUj84lqien3OrEgyiSbuLnv5XEcwjpZvkEnYMClhCPzmQAS83RpV/IK1KBzd1j0ZqZQ4L
 cWF7iDNlTprp6vtIdUmi1sx0cJF06nsgvWvp2OixoFPCN66hofxDNciL/xDbI9Z8NYm61sygcZx
 EEPu4ZlhGsGcAqEPD0ezdImh18vm0TTe9R7EwEUwEmmm6yYaJnM6gqssjP9UymrhLdj2wvlVxAg
 leAsNi7KSw2EQoTtzccoIW4zKqTi88Jj82I/wEMAdsHuAzTmeMwRHGcFH+grCCj9TzRB6pmaJge
 J4WoNaC/xazYDMAHfgQqzcyqQLHq4mj4mkmx/O2NZmSrDOS2061dLgi0sgg5qPv0TfymRt1BtmQ
 GZGS3e2C6Zy8FYkMzaxcdUe1Rh9rC5bwVvjr2pZfIhDdT+4D1fP9c9/9stBvdvUWcqoZ1KDs2Su
 7WwaNZ3HT3nKNMNKBeA==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b177dba cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Mff2T79I9QoklSsvPgH4jJSIpuMAQwpS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2Jn1zTXWopVT
 IfJ1ZovFrvRH5EHNN4w7I0snkQpwAIwod9zAIOqzxN/pCmiUxw+JE6pn1BK1fsC2/mFYrZaGP41
 0D+IzcovZ6G92KW1IGo0h7mCF1r0Hc8=
X-Proofpoint-GUID: Mff2T79I9QoklSsvPgH4jJSIpuMAQwpS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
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
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -16,6 +16,7 @@
 #include <linux/of_graph.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_combo {
@@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
+	.toggle_gdsc		= true,
 };
 
 static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
@@ -4723,16 +4728,25 @@ static void qmp_combo_disable_autonomous_mode(struct qmp_combo *qmp)
 static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 {
 	struct qmp_combo *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
 	guard(mutex)(&qmp->phy_mutex);
+	dev_pm_genpd_set_hwmode(dev, false);
 
 	if (!qmp->init_count) {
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
 	qmp_combo_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1

