Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701619;
	b=rFNTNMhV7JKAGCW6PpywOCwoF5MTu6T6ugKF3Bh60wtdnlunkcC4AWeOwu/IbPDgRsAN
	 w+d+j9+d7DrKpu+nZ+VTOEd+wllESczRJxRsDh+SDx+TJliu8TNY0ehDi0A2UKmR8f4dF
	 4EE3xE6u0edVnnWmeExoe3QsDFcXpgJdev7fZ6oUGMZNSwwXSEX3T6fiBExQJMGly9C6e
	 m5MuPEjJh/vujF9fb8BLjivAUlCgQ04w68zt7H8UF2z9z4tKFIDtW7a0OXpFbcGAaXVn4
	 sdL0We4j/85NuzoBJQiLg18mG45WfDVeaD1tDv7erUDn95jttoX8UuyDsSyqofmrdiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
	b=igfI6xrLcuZ5sSTQqn2k5NKGbF+35kO5Ev4rCFGImEPJwaCH8h9q28Cyw6gd5B85yF0W
	 mhgHO8M+XTPF/bHk5CEAYARXCvI2vSlDrV4W+tI089Bnkymvp6emYDpBq8YHXfctABJkg
	 KidhJ2vFKqeIuAsNgsCJDIyxdMx8buC5nnvS1WhtkEku42RDsjtnys6Rs1hehjHuBv3fS
	 9aLAr+FwsCV+BbrTLLOBTG9gMM9Bht/b67oGQJRifBv270wW98dBG7k5aWG49ea9W5Tmw
	 546IBt4OxI9dTdMCcSN6sWwqb4ZjgZusDQLKyueXNkjOWtf6/hrTp/APIwP5TAeYijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE65606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 03:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDNM5864177
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 03:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=; b=EvBDKRHHV3mnXC4w
	VOso4AUUpKlnsn/KixPK+1uiDw2XKhI/Ja+TE2ccC0Oo7jWsU8JMkedBB7fUDApl
	Kc9Vwl/1HIV5DPSV8OFTmEuOMpCb91a9ySx+IfZ9dvcTHyAPqo0i6BTwdHD2ePrU
	3/3l8phBMFq40ku/NZC878SoNTmGxfQXsV7eJVN0lCgBG5es9pIbZthIXavMQ3Z5
	LleWyvDCDBSVbFi/mxXx/ECkERvO4IZKQiVJJVPPYd/HXW1hMc5BWQlHKpNmrdqm
	+HR4O1vamH9cu4NKFVa11hVOUx62dtYWFZFC2oneSQf2Auloifri2usLSXkuAS61
	vUVD+A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebe1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:46:58 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0329e57eeso3737595ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701618; x=1797306418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=Jd5U+rgFx09hj0Zs4TcMSkrCZ2SBhP6MNljB5eTzTqDO8K2HjvFjDlewf/z+/aEZwY
         I171p/VRCRHyQCXE5a6GbIuBXnlZF2NVjvoSuZAjFoHk9SooxxXt2qGCdx38krBHxz2u
         AdeuVShjPIhiScdHUkUOJoDx40z05GlLsc0Bf7w9kC+LJ92L6vl7A3z5jY+e5n42fRby
         jowKwLXCOh0xN9A/g3Mg8cbur6YMZxyprsuXxt00gAA6E3wXLTgy5pKOeTsinoNV5lNM
         mitVgoDLh9rfQUMpNl+didtBbedYdbHYtvMXKGFHzpLIYfCdsRAgaJlT5bAyw9vQca4q
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701618; x=1797306418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=PUpfIjujY+QhALo341plSZ7hW9dgxwwY1zYALm2ZD0+Fhu9GM5qW9togOqlyV0ZV/A
         wMnhfGVZ3hSwXNuZqLyMw4NAWWNxr7GOjNIpDv8IgUhTFPm3B3EBC2oNMAJjajm1LYFT
         8xwYHvahZydDsbYwfKV20pPQhp6mPbKRtQdlW3Q/VkC/fxFwpv6oKSARpqTgH5FDc6vF
         7aWzWmkj5WmEeXnNvL4qIwP+FmrG68OyEDUtYIGDrYvBwF4aAKYOKeuFIX3ZAO29Au5l
         A3cCWdhbBmOk0P85OLjMTzRrXIyHNuZGCvumKYe6nJ+LSqSqPMVB4CpHzSCn3eQ5kvXk
         gP/g==
X-Forwarded-Encrypted: i=1; AL+hErHWUuJyQHWyY1pR2lOlofaqGfloAsgu71Ef2bNcUZGZr6dBoLh/QGsbt9I1BlPNQqbbaD8aQXM1Bs8rjOFD@vger.kernel.org
X-Gm-Message-State: AB4q+uH8ixnSPpxb9PkHwEvCZqrAzs3MsmJpp28gUL/9NWdHrTa6cZHS
	XIEFGsvH54ZaaxF1AB8+p/zmTXbiSCCtmFizZQHCIa2xun2gSCCR0x8lFh784+UNRTtbdxnc6+9
	pUW5Ma9BzJJXOPv9epJw/640ZNgaA6noyuyWQArKAWo9PQvEKLTTUIZqaAOXxML9d4YrqPK5ogM
	Bb
X-Gm-Gg: AZFdTZcA+vyqREXLniMFfkSvHvLJMaquqC65eHwdOqEpEXPxXzR4ky9qwnq9tQKPX4c
	szkK3ONuA39Ngr6bjNDYhOUnNojbmAe2Zz8MO2QWr0D4YYyMy/7kr+wpg5KjVYSkFiuLctFmypl
	HWT7ksYd6IyxZes+H/+7HqEf6AO3mrSBooFWUpVSClsc/eiJvonGPO3PtiU2dRTOIoC6PSKU+jh
	DQvDE86tYDJYlmUCPYDytxLQ8qVqa8A/iARe4kpE0FRwXyuMR51UBwvn4wsDpmPOtizVWbG4s3e
	FrZIbKLRmmFS6fy95rZgTcn4JDbzGttYKl1uHlqEG6VZ5CenSxTZPutgn30XuyntyVwHMn2A23g
	k4tqYNuJvYWU5YVKZ5bp8HIM2v9RyFlzLs3Zi/lCAKCA7y484Wq5y3asorOHmt2RenaO3b/PlHO
	QSIIB8
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468905ad.55.1796701617588;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468645ad.55.1796701617122;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:56 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:57 +0530
Subject: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On during
 host mode bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: kTz0ZUdBoDCaiavr6vCtvbbIV_1y1ZGp
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b177db2 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=g78jQFkTSXp5-VZghQ0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX5ZG7KQBAWRyw
 pa86bbB3IQQUOoci0hQKiH2CKj8Ely8GdPT1p64R3rRXF9W+46iTe8EqZ3k3LtacGVbI3WymcO5
 dDqQfMhVbyDkAQq1Zy8PNEHBZ/uKvfsT0XQ69eYWENe+0IW0MiTS86Jb6NDGqGthKkziD/HzILM
 gW/qHotpE7ygU8DjZXL+B1D0h7pc3uJlSOhoMPMU1GVFcPeDIo8fX2RTlGBHq9nPb+B5t5BT1nI
 Ieh67K89yUpE9uyM3uyWtUOGbGMv6pms5UCb3h6WButEFSrvWy1N+CRo/Th5TxI4OZGxhd0f2UF
 6g1rA7lPp6nN3gLAWumAznQIfjUad6K/3IefbeIon1s3RerVZ33Zmn4KljJeuhqVjTf+W4GdYWb
 4MzTUAzEy66oJgLoIrKldQdwNsPbAKncMzoy8rBNwrN9jS4/tskb5/kgQ8xIZVWMWvPxRkgTXfO
 axmi3MX2/kp8ozNKvzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX+RaqSipsuNw9
 +A2ucJFx6F1yjM1fmALjwrnCLs/u27lm6dCsIzlenjhmhYx+aYiJlVBZAQJFjSSLwhunAR3+BTv
 8Y+Odh/TN/KD3qmP5YB91CTWR2rM2WU=
X-Proofpoint-GUID: kTz0ZUdBoDCaiavr6vCtvbbIV_1y1ZGp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

When we perform suspend in host mode, there is a xHCI crash seen on
resume. During bus suspend use case if the device is wakeup capable,
the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
it to false to ensure GDSC is turned OFF during cable disconnect or
non-wakeup scenarios.

Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
+		dev_pm_genpd_set_hwmode(qcom->dev, true);
 	}
 
 	qcom->is_suspended = true;
@@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	dev_pm_genpd_set_hwmode(qcom->dev, false);
+
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 

-- 
2.56.1

