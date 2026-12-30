Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649580;
	b=2M8k8fmnGcp1h8PDsnVl9Uo+0lDnPKY18f8F9uV9qcq3+fac8tI4WPlqT/fKG777s+84
	 LfUkuneRdDgk7tb/9kD0FH1Vi8yU/bni7PR74Sgol5tfmoKLSQphW5vCqfnQkz0TEM0AC
	 5W7cAVpDhymjggaIbDFogFBr6kjh3VFVKgHE5eQ3jq4Pt8oFGqjcuQnymySRgviBpS/k2
	 KFtOYNJ/sNihXRHQX7HkQ51/I0r2LsK+h0wAJLgNec9pgMlPaA/5FGsx4KBX3j3ilcmNB
	 LkQSaWVlRY5kuonkmigDRvdWHqus93pE1ux/dg3uJOoK+ATFR9WB6ilTjwptng8Pgzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
	b=JmpFkHm2dbS5X0fise3Dnblw2GZ7LXS8nTEdT3QpLG7Nzr0wGa4nibqBWhkEitb3ZCjS
	 V5FQxQ6Jt7SWDy2C5spCP2ZVtvGg8f1TzHfGoAU6zdrOHFrHnQWb4kgbEMsGEwBEbJpdu
	 WLgxunTba+p23/X8JruwxaRUM25gtzdY/Gu2HACijHCySaqghb39RXcYdFZfJcs2w73Cu
	 VPx+gsicnEdphRrZLADOszzmn5Yj+bigAtDvMf6KvQV6dEib2ekqWFitK6Q/kSxeiavGg
	 9bpo2OCmEAKTUM2emgV4aJFvhRaJ+vGbf4nUlKr9ur8BvQZpPBBa4k7sc8z4ZzgT/jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrBNIE6E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6F9606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6F9606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WwWmRb8C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrBNIE6E
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqXtG3418030
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mzGvZKLS0Dm
	YN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=; b=WwWmRb8CxJrAksP5iZGt05O1ht7
	VH07wC7TjRcTKARyQaXygnCrul6pKN93pRS97GHbK5DMfisLLG2SKM4FYoAo8UT8
	x7UEQEtLaL48UMuhySarRihfD6zGPA54AGRGBDuetQwwfGmBU9PlwtqBEx6n3+OW
	KT7iLnfROEAbUBHmt2QHOTJM5Bo0LGKA1qgsAzqW9ThxbXvO4MMViP3/i8VJXsUj
	Co+HbgmiIL4BHLhzhU47Z5iGLbTWPFduE1ixhJicgVVVRr33Mfan6a0ml9mF9N0g
	WhuG6qLd71Q3iA+1VScwxYqjLaCMlXFlp4tx2jbmTwKMZ6QZdkGLo+6Q3NQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hf5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:58 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2aaf759e8so1903591b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649578; x=1799254378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=UrBNIE6ESPpufvbZVaYFneBx34MriX4amFQW4MPXXpo4EjVMmm0mwoorr6GhqbDq9C
         gHtFOZfJUuMYnxxkuCJRli47YtQDX2vMvGQJpOVjB8/eFtV3rZYwADIKnbjJCm2Qo8Qx
         rVnJyVoCW8WdeP9Q2d2arWhCI/ZUM8I0zHvltqk+ELNdsu0rxrfHDMdBf/3Zf8V5qhRt
         IRg3bpcEUtUOK5HCp49e5T326W/vvpyehoW2e/x3V6f9gB8AN2udwM5UYxMApEEQ32/j
         6WxXy0ukp4exVvA3uuCOD1QvG2a6wwUvxNqictf7PHng8XdFe/3xaVtLiH9fqst36Phq
         BaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649578; x=1799254378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzGvZKLS0DmYN9qJOyT58+eIMGhD0zi0KXA9TEXugBI=;
        b=uafnOo3ZeX6fs1mBdZ7JLh2MmbuMYeH7LCc8MGiJXg2M3r4GU23U4v6HfTndmeVQAz
         wLiIZJKnblAQ0W9xSsCCJ1ao5qHfeOibIj/r8SyxP3ToPHEg55Pn/y9eiBl3YlzRoz6Y
         /ilitYE3p6S0M9h20pXB5XooL02kx44smROQ8oBr7+h4MIodpfA1EZJKt5OMnvugc41X
         uEHhBMoGciBs7nra8wVe2IL1ihVp5OSz+JNCCHQmjTckBNTgLsJCg5FHm0JkZhl2nK3A
         z4u5ph++HdB3TyU/w6YG277jgHabhERM7aBrCCMNQtrkt0KrPbA8uS0LSTNU1Hv/LrVj
         XHHQ==
X-Forwarded-Encrypted: i=1; AL+hErGgCYGSNGYCoWosLW8TJCQBC8HyDoZ0e1O8LhBqD815qGZubeLqRN9Wd5ZTh2kij844jCJgrAJ9pZWvLaNw@vger.kernel.org
X-Gm-Message-State: AB4q+uFtctYVlKyQOTx/0aSC2Eapgp603jimUhgrtQa7Vaqba2g0dtlE
	IgUIU5WNgMBIf5Y/f9X9qVZoFtoGI01eF+gsAkE4ig4HGlnmOSR6Y9f+rJbQg3TC8vzHc3gAOXg
	9EEmAocIDBThPmUB7gHrUwngyCux+cLN4mwvQpFIGUd5qBSClw67Adzc8ZPbn1b2CSew4
X-Gm-Gg: AZFdTZexc/2qWQvWjWMJq8ZAftb/O4ZztR9dcEvxja3VEnZziPm9Bo187+RaubS3Ao9
	eEpe3mSKGPgpI0UR9pTDf+nHmjlH956O7k44Cb3W7kaonEU0EMe57xbHmIeWdvdZNTD9VaPYd0d
	BQERRktshnDOtpjgYRDrSzCqjYZmoIexAP3bE/Zoblp7Flpt8CmOzx8jsJPfomN1ZDSQbd8D7rg
	kBl/2bkxQ0Upi299xXps92acoleGXciq0EqMbC98NxI9J5rB0rSPN4DwCtk84Rnr0mIxSGa01pV
	funCVncjJWymt/t5OWPnlaW/Q2uNPc1wwTn1KNdNfhKaJgkSPAhMtVdK+OOtb4Em0O0jITKmeeM
	GI7aHODOfs/B+qOsxmRKAhf57z95gUNLQ9qa5tvbLFJr4XcbVkbd/sGk9H5vcDagqVnz8erKAX1
	DJnOitLQ+tYq9LuajYJfnG0Vh9up/CTxq7uMyrH8gQO6TAO2crQUG6EOk0yLqCPsSRKWLaW3bHx
	h0=
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034056b3a.7.1798649577627;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
X-Received: by 2002:a05:6a00:21c2:b0:8e9:301c:89c9 with SMTP id d2e1a72fcca58-8f274c10189mr20034045b3a.7.1798649577163;
        Wed, 30 Dec 2026 08:52:57 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:56 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
Date: Wed, 30 Dec 2026 22:22:33 +0530
Message-Id: <20261230165239.3626774-3-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-GUID: U4efz7Z9Ik86CEEwJeoBbHUD3VFIKX2D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX0mMGHNVXgkV6
 UoC41iMP9TCJ6GeEMumgADUs0dIkanpN9ofZd5cSJ2fc04RU3ijpDVKQr3ZPyedJ8M0zPyPzoB3
 lDLt65AmuVQ197rNG2xoAWHY9Ea+vGQ=
X-Proofpoint-ORIG-GUID: U4efz7Z9Ik86CEEwJeoBbHUD3VFIKX2D
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3536ea cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=_CERGKnfinuD59yQKzQA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX2erPboR1mYI9
 Hj/AuazhAwMNw57prDwL49fpZj0I2fKvtPVY0j/kITwB7oC7PuOH3LyL6p1A2F0GcIQuJ+Lb1KR
 Se7p3G22rYsWSVU0QN6atijzeEdL/vlz367re7ukZqAgEhXKFbTi9DoUt2qHyJBWNZQkuA1UY1x
 5QrYrILvh9u/8F9SMcSTciws/V/UaOu+q5kC5xaxpgtvQESGaXTKr+a9cWbptu8f19/DpOV9DxF
 9oPdyxA3+Il/EGuqfB2mZXMBh2SEalMdxQiji7ZWXWuHjUG4eyKbieeEkj0Th1AnYEiyFIjSSLw
 R2Rycqf3LJF8YxRKZpDEKXVWdMArr6/HYzeBsczndlfyRO6Mn53I969MKMSVYSsUl8KbHjd4IYT
 XIpnFGFNgrsGBa/OHoR8HiaizIbjWpF6h7B1dC6nc0OoJakIwjhDfh0hWx4kSEmt6yNrW8Oe9rW
 JduPEQLsP91vzCT6S0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

Add IPCC client IDs associated with the Real-Time
Subsystem (RTSS) cores on the lemans and monaco platforms.

These identifiers represent the RTSS communication endpoints
exposed through the SoC IPCC hardware.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 include/dt-bindings/mailbox/qcom-ipcc.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/dt-bindings/mailbox/qcom-ipcc.h b/include/dt-bindings/mailbox/qcom-ipcc.h
index fd85a79381b3..b9f358a9b7ae 100644
--- a/include/dt-bindings/mailbox/qcom-ipcc.h
+++ b/include/dt-bindings/mailbox/qcom-ipcc.h
@@ -33,6 +33,10 @@
 #define IPCC_CLIENT_NSP1		18
 #define IPCC_CLIENT_TME			23
 #define IPCC_CLIENT_WPSS		24
+#define IPCC_CLIENT_RTSS0		27
+#define IPCC_CLIENT_RTSS1		28
+#define IPCC_CLIENT_RTSS2		29
+#define IPCC_CLIENT_RTSS3		30
 #define IPCC_CLIENT_GPDSP0		31
 #define IPCC_CLIENT_GPDSP1		32
 
-- 
2.34.1

