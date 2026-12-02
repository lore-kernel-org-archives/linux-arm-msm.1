Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206134;
	b=atugDAKG3T9g5r3gy8bYlOArOwHVFg4BnU7+VFgpy9nFHMW/6UoSDtXpECB7MB2QhxHi
	 t9g+L+BrPUxEHSfLltxWLvaPaa692XKQeiW8X8xOaduufzk+tuD2gKxDfqcdI0CysZQvb
	 1qaxHpTuFCtpZowOX59BIhPoI8Tlnyb28i7zqJ7LV5mojxtA2QSmcG1Ni/c52iocwn2mi
	 zbZWRb66NxGYj5d5SANZZqQ5WYn+M/qc1zLRxBMNEx2jaNw9lKWAfBiYYQy4cVH2kOeW1
	 6nMCONaHQxt35Ew2IUdpoukd76aSfGRBXfKXNHQb1uRhMGl4FjpvYor+xdJE3uKXXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
	b=LhVxolcJV98e31DhCIdvzTiIxK5WjPwAXDuQHJeH6p/gq05IZJW//7fo8P77yHPU9ZFr
	 qacKjrLGpkGrc2MZ4bTOT4kDK72N59I95G2JUhEFvQh1qBwfgA9y2oL3pPF0ZToGX8Q9U
	 eLTSzqM0J8RTrGuntDChkNvkpX4hu44LodCsQj3g5mIGI8VfM7L0K/D+XmNxf3Ihb8A+W
	 1OYheusw+LWvPeYsXWangBa8sOXDwOzgf8X5JM9nEOsgRa/OdQ/W98iyJ9dXPd+Jdwg/O
	 niX62kpnF0oA4SGB12xLPXBTqPgF2gHj+4mfIkeQHBUGBIIADe+YxHDVTaPW+/QY/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1DBDldM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtlmTweH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4839606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4839606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1DBDldM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtlmTweH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7g92382969
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:08:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3pPQ2MPJWP7
	iHxqrkweJijxjZURjy7kGO4poiPjcDec=; b=P1DBDldMAJpD0QXXomLu8EnPL+6
	T/yZX9PU+jVm/jQx3dDZB/tZOZfzA01uq/JvIcjZjxHt712/sNLHI0tXvKnbCCB/
	RwEMt6K/ZNkUOyQku9o2TeRhfpnuhoBuLTveL47yDwRtjBetnvNFyVXTrqWO7TVm
	RT0jQ4Fvu6bCaC4G2II//RmMHVlhY6vJV2aQR5gx/yg6+gjflqQ7VgyvLFmUrZq/
	sOuiH2kLAy4e1Z6wpsBHpatHoFvMpIXh7A1bMFn403Nwt+YbbSity6IRCTEYOtev
	2VemIodrAXGFLJgasAQTvse6zBlpManC1lpJNPpXywY3lObrd2FlnbIeabA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jsgb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:08:52 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso110567735ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206132; x=1796810932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
        b=RtlmTweHafQZqxkqm83TdAKgnUGV9ZspgZH/htiTmOHKnbmP7V1o+t1Gb7Q+QhSKZk
         l7S8hBvgxpTVlv8zamQNrSpJ3/e7est926jePhpkicePueDjl04/T1s1grjE0eQ7zbuG
         CJ5iq7GIJHpa8JHvlyYUqMrJXb6gKbbIkPONturKWaixSukOOn/ZqamCUDsWyniJKpfk
         6I/RpHUtc/HlDdf/9V1qwDS8WItRRLldfBndqG5/W+MAmkhpza8+DnAN1AX8QmsdBI2B
         mcVY1j2jCDtyDWQeg+hJ1+t4yU0L/XZYwFE5iBvvamC18MObSzl6rfOf5Ivutd7l7hAu
         e/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206132; x=1796810932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
        b=aBvCXmFlas3JpEXKVhu9zB/hj64LqZXRqY2kvdfT4H2JBHFaS8uezgN1BfrVVsF+P+
         Sp12I/Plykj+rfV0E9gJu5rKa8zfo6b9BcS3+5ZKEjcAReKKbePUGw9P43HsghaNOEKh
         Js6VcViyIHFT5nWFs2vNARcNgnfiNUU5Cwd7pnH5VLa59X59wnN7SSs8SfC6R4DSSsPT
         g/H5LVUHHI0OHxBBLLgfP80YQFrVgUMT9jXHqp79tl5Z0JMrxUJRFGPJIctDy1ZyG+1k
         P7hqr8pJG89iHUWbL/xlH6jjDaTM0BAXhB7FmkZR0ffBBZYMz03NEEFVNAD8p8btN7IB
         rOQA==
X-Forwarded-Encrypted: i=1; AL+hErE/+Fw7qUTA/LLWKnaAVZZF2aOtKL7iFxElkLRlMMaWQtd8aOBkZEgg5GqityApZNelYTqHSSfCJXZove7W@vger.kernel.org
X-Gm-Message-State: APuU4Z8QggBuZllObsS7O4UrAC+q4J363WTtDLHj+b6Pf74sQaHU8Bc/
	Wq0MooEekkCLBri+79YCrhb76xD4Lokld142/68vTq9tvcbuccYxwn7wgAfLt45YQGKHfXw3+/m
	eyxlGXBXl5RbWtsWEOaVVGqbFJ4pxdc9rQHm1rWXaJ/fvEu0k2CD3w7y2d+LWedcc/ADwKiYzzX
	Mw
X-Gm-Gg: AZFdTZdUeSIjF27qwwOKchh/a73k5qFAIsVYtPNgDBPHHM8zy4OTl8ugMRQdzlD3jHh
	pArBXR7c3Kj4+GfcLqy+lTgknphQvKrpxol5aV/YrYXxrHgqgqFtfmtRde8BPUweVdwX0m19zL6
	BTPFyiVoADLLw7CJYLsga2I+GQnRrmk3JwF/171LSXfvCeZ2dHt/JZBG0buL1iYzaxmnHRG4KdY
	u94aclUtf5EeM8ba22O4K2XHMHbhz5uTQeOTcHeHHnbEWruJhZD8sumrrigVlZyLR5JSctyUepv
	RUOUQkji5WpWNI8IaaGyOhCTMjRJI2eVZqJ6d7XTYSrUWzvO/OA7nd4VOgPIWjKbIrj7pBur/VS
	sLj1tDnqVxwM6xVc9z80YucF5huJHwhSHkmoveWgkLaqrwNcv6tIbMl+PoKdXSyMuwuDkrpnFca
	VnRw==
X-Received: by 2002:a17:902:e543:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f12fcf0118mr148897235ad.16.1796206132145;
        Wed, 02 Dec 2026 02:08:52 -0800 (PST)
X-Received: by 2002:a17:902:e543:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f12fcf0118mr148897005ad.16.1796206131664;
        Wed, 02 Dec 2026 02:08:51 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:51 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 1/2] phy: qcom: qmp-usb: Add PM suspend/resume callbacks
Date: Wed,  2 Dec 2026 15:38:14 +0530
Message-Id: <20261202100815.3144017-2-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fee34 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=vCST9SBtFqtK-UOPRAwA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXxfaE9JnwZ4sK
 UP6fxi9T7nBkNcjzDFESODYVYawj1rhFv4w/so4pER+QTmFGIp3Wxpd9nsOdYV3mpwYzSBPYlK2
 D45AGOAisfQ4GpgoirriuN+QDdZHNG0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX/vcn8Dqd4UkE
 zwQhhvnBQgODrL69KKBSmrhMHO1VondM7URnBc1b9/sIJrA1L8LTS+qjiPB8PWZqMcBzOvX4Qpz
 udfSbYD5yF5r+Egj3rD07QDdWvAdxFrUM1aESXLWHQEP+dTyZVzYFZ0zTtIVnRPdExbFxGlZRZS
 3HILhYOSYR/UA28x68v0vgRtg3zkYI4uL1agPP9g/o178BElYhxsAQuqtm/ZvgXKN13cUhHYrq2
 z7qhg6H9j5KJmMkeGcL/7sjgZbo/H2Cb/K+n5NWtPyHJxmom0qBnLbpljTC2AnyNDFQYDYeRaZ2
 LjHgx0p3kuDUJIgFkHcM/rHfQx4/NqPJ+cdVYld2igXE6s28Hcm9bPaIWIrckL/DTP3SRNrYVU6
 eH0/Kq6woxwUzND4d7lC8ydGgwN6cC/4yEkELm8mgZiYy5uehWrEzBRaGGjxjjH5hLltveghDor
 jIKoK8a3ZTPiSgn7L0g==
X-Proofpoint-ORIG-GUID: ncWbF_BR-RsGpg7Mjy9Pp6h6RSdQW0r7
X-Proofpoint-GUID: ncWbF_BR-RsGpg7Mjy9Pp6h6RSdQW0r7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040

Currently when we perform system suspend, the phy clocks aren't
turned off, this leads to power leakage. Prevent this by adding
PM suspend/resume callbacks for the qmp-usb phy which toggles
clocks on/off correspondingly.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6348bb68d822..9e056956100b 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -2126,10 +2126,9 @@ static int __maybe_unused qmp_usb_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops qmp_usb_pm_ops = {
-	SET_RUNTIME_PM_OPS(qmp_usb_runtime_suspend,
-			   qmp_usb_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(qmp_usb_pm_ops,
+				 qmp_usb_runtime_suspend,
+				 qmp_usb_runtime_resume, NULL);
 
 static int qmp_usb_reset_init(struct qmp_usb *qmp,
 			      const char *const *reset_list,
@@ -2509,7 +2508,7 @@ static struct platform_driver qmp_usb_driver = {
 	.probe		= qmp_usb_probe,
 	.driver = {
 		.name	= "qcom-qmp-usb-phy",
-		.pm	= &qmp_usb_pm_ops,
+		.pm	= pm_ptr(&qmp_usb_pm_ops),
 		.of_match_table = qmp_usb_of_match_table,
 	},
 };
-- 
2.34.1

