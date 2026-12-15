Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360320;
	b=RQKGRtI3yzHvVAf1WVvTRoAj40tnaeBY55O2lSHgJm2CbAPVB5qBjKAEXIU5RiI4Ogr4
	 HHztd7TsixSJG73rJBcFGCrBUDdSDRCZvFrMwE4FfjLPNpHaqXHJkGlc1IktMOVi6I1/m
	 0MIruQ9GXEmHCXOjBkc4P/BhdyfYzthcDqIWwfXX4cPSI0aBz92KU2UklGlTR8bk0XedE
	 6WV0fiA3hknLVb4gN3bcIdwqw5htZDa7JNyDsrG1L6dTpgjbeVuWD/YeKQA+g4LHoKEIt
	 +BqwaXjQoooraOK7ElVFuUF8HIjeksYtrOmIqTNW5TVt1sUml57N0WUejMBPpVuRYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
	b=5lefElvBjLOcCK/CTjUOJVsPL61mQZvkgo2xk9GqmF477Id44mVfZ9vU22RsNOeZftqQ
	 qBOppnv26BO2oC5T/bgt6MKhBRSkVn1n0mv01XjYkQAV8eCIstyA9FbvEAyws/2cKcCzO
	 JqcKGcvk6LOgRM1iLN+Y69D+JYztSxedGPeU2eMF3cBPg8C2k+uLYBUMjwWbmJRfXg76v
	 Zfy1KJ/RfkF4rTiptZt5LSEAGCiaGghOuvv1qH5Nw7B9XRe9finxNWYUGZLpNfR6rXy1e
	 Y2YLI+u404L0Y4IBT3SI//22pmYhPmzc/3uf/2mlbuTi74nNbWERt7CohbxEmLwYYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duPFiTZW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fblPw9FH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE1A606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE1A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=duPFiTZW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fblPw9FH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwVwa604351
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=; b=duPFiTZW/8Lcrffh
	XD+XEdUlDSh/dHVZTeXftDiwMRGQ40gefJFd3QaRCU6ldmQHpUUnkBhVSYYbWZVh
	BoLpj638Jp/mC7CKaczHQs/D/XkvXG2ChWvfWQcFPxrrhnOJyZT6oKJvZOiypY3U
	iUHz0mxIiHmA1E+biY/jQf+gooxkt8lraKhYatxDu+UFqzJsed+XhSMlTDYMa6gl
	ebMhzcE6DSOnbapGtEA7NJ9Oc3PV9lpyNU/dGrgrnmeVR/Cj1BHGXQvU0k4kd0BN
	WmyxTSYcJEIXtBUiBofwHmEsmgLkiODsatmj5wQpCF6nvF8cW6Fl8cQlG4mkuyK+
	RJLjeQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53vjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bb7f70b06so21852651cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360318; x=1797965118; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
        b=fblPw9FHBba3Xox1IDvs0IXOIMHJlATg3oqKaNoPdAto/XJ9zwKkj5rQIN9S6l+FLm
         0IgtIyuA68iW0hF1pfRpemCLqSQwtaMuX+PPWjUC96LBM0Vv4HrKqPXE/pZ7nUP4Psuf
         /sb/BSMwGsdDJmO1SxexzmDQZPfJmyJ2beK4rHyy1mz0roXiHb/Mj+ZPlSM3UH5Ja1zn
         CJT8NMpI5sb5hA2+OthCc4ng5NYnNnp3BHGIG/6AY+fLRtvhAx0lTT4EGXdmCXNmsT2K
         D4ysaGA1bcg50o2th+8FExPCe3jr9yFBeLh7Bw0DGRcpl5KdlpuQ5x8s/ZdOtkoiqnDJ
         UMag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360318; x=1797965118;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mpU+zci3yZxViF8iQlnyPckXPdeRV2DLzTTJXNGKA8=;
        b=V8pPd46Q8W7X+iRzPn55uHH3uEbq60abW4goT1CqPxUe3D6OkwuM2PUh5R6xKtvTni
         kb7YHPN63t3vxF+5xN6Ti5VUwHa4HYaKjEszaBdsIfUKxmX+25SUoe37peDLEEjOB+kR
         RRodgwWf2mrA4oDBpUk7wf80aTWOOEhbYXqkZtY2tn0ADiFZQOBRJJtI+z7FqEgDttPq
         QTuzzXn9L+oAFs6Ej+hR0CgyN/8dICWXCYtMtU88ONsVeLxL2qf5nf+hRuOh/PZdskCN
         6MORxguX02fgwuw94qefrReChy11uyoupusshfd5P7b+gMmuK25K7IbTB3kYFCDksIe9
         G0fQ==
X-Forwarded-Encrypted: i=1; AL+hErFnVpwiO5c/V5ckakcSwgrvG8NoLFde+hb7MEj+2UwdhM4MrX50PMVfVv4QROQIBDPY1EB6aV8Fc+wzD7GQ@vger.kernel.org
X-Gm-Message-State: AB4q+uH6WUdaA/Uj4qrOS7EcnOFyRl9xJtpMGgD/YR453ALs8LuWXPt8
	aKpsn8oUT5fcTg8O1E8ypkeZJc6E144Y5ogTxGBgkg8m4cESq5rLCEVKeKogOyzKum+lP5u+8qk
	/YT7VZotOik8xrdsvgaHVsrRYsxXmpyduioC03HDhJpZ2FYJDa69Zr/q+kZ/ILvG0LLQ2
X-Gm-Gg: AZFdTZdz9wC4TrjhNQVzRAUF2mV1gs1UpUSB9Mh0T8/Wdh23X16pSuD8xhM6YQ+iDO/
	iq4YPVI7ECPEekNlB2A0KuVRhWpsHNRctcIHBT/yzNTGVHooenqpPlOiM9bmRhzxC1CukaHqfSg
	58/jpSGoUTrRtSFZsVAGpTXokDPo+obgVjH1VumSlcf7RoNDPi6ct3YF3kr5GFLgQsIpEC1Cvvc
	Z56CV9YjSHgkqcfsvIb0zu0G0juOBBqVR2TYjBuwlOXH108qtFhwZNjkznOfGPHeWoOJxdBK8mz
	iGJLkqIX03mFq3aTJ4C2f5/l36NNf8QXA6rpEOWtK5kmnQqVW4L8L3JOljNyv8MDEXSbNE3jzDW
	tCxAaIim+1x1GqKyfem3khcm727ufane3TjK4xbQobbcdCNy5YuF4C3IF8VKcfqiuWvkAjljG+T
	wdNjM4DPk6ttc+RcpNUBr7CydGG3g4ABKtccGOvaiK8yfXJsZxBIRd7nlM7Coe83evIi0OhIrr
X-Received: by 2002:ac8:5d93:0:b0:535:a5f7:d594 with SMTP id d75a77b69052e-5603008d3d7mr55435131cf.35.1797360317663;
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
X-Received: by 2002:ac8:5d93:0:b0:535:a5f7:d594 with SMTP id d75a77b69052e-5603008d3d7mr55434561cf.35.1797360317051;
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:05 +0200
Subject: [PATCH v2 2/4] dt-bindings: usb: ci-hdrc-usb2: allow required-opps
 on qcom controllers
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-2-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=969;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PGz4sVq9vvM7Ac1xunh3v3IOgp/ihDElClNd84PtWhA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq1wv+JLI/q1GDqT5+RA9nxjm1aj4tQCOK9L
 TTGQYlRA6OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtQAKCRCLPIo+Aiko
 1WaYB/9LCXXOiJNzTnhl2SoNec7osU2M6HH/vWtHZxinmonVDlgK0dDvmqhifjVTaMcGoYLnt08
 NLb6MLf1eR7KtHhaG1eVD91ebStOX4CXvP47drKk4DSOKpPMvN1Gd1Wbgfa2ZteHquNKmV77LTM
 FwVYhLpM3ZizlDv4Td8ZEnXH0jyT1PZkRlCIcUA+a4pGBiOnZDY0tkYqG0rLFVTKJ2nbHK9wtrf
 QmF52MfO5gLAas7sib1TUCo27gybcRdIcGRLiAOEC7l63vohAar7v2SBcr8k6V37SIG2Knt6Oil
 vg07QaQOC5q7BE96UElCGgYD0IGSOrApId9OwakBVyU+Ffor
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b218abe cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Qm_6UhG0NC5SbM6R8C4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX6RFUGWZNnRKE
 U9pL2xaaJ0/BjUwglTf3IhwnhrtZhgiDTTmX9gpvQ9HnV320Awqo139ucLsRya44yXOL2V8YRiD
 2GgZ0e0mF6A/i6nGIY0nTkpa8/Q/SLWwvOTU2u4jO0sNBQ4KBImaMhQ48hJU9xZ13ggV6FMA7tv
 oaiMGeiUOeZ29F+yPL2JfvnYlYBzQZuolTsHia09x/nDNdMR1nTUQF/xGWrlsQ99kve9IoNW/Rq
 En90O3WcWJdmNFdBfMZqAopNNXP6ZQLxuAJcwoSpY03oTDP6vgQ5hXD/kMwzgHIDe2e+7NH/cII
 R6c5tg0dukziKZa1oK4WnZDNQ6qmVel0zwTYTpEobWG/P43Kr5n7YNxdACKQ0Mc8sUgP2mhDwDe
 ETA+o0GbRSUTd8WYEimIQZGjWowgkzDYk8IoU0ctRqq3a54GzSsLlx586RDhGUO15+StidzZPaZ
 FXcHFpn7u8D7rrF8QPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX7SndFgVgMAZq
 ZpKqOkH6iv79pTA+IirIl/yzFwczBekw2fq/evOg3IG/ec/4YLwaJFioGvss6mlyDKCAZX0LcC6
 KnuW2ezX0npxzn6MQLtGtosrX0UbmrU=
X-Proofpoint-ORIG-GUID: I6_52AAWESeZiPuhlj0lLKVSpz3MG4XG
X-Proofpoint-GUID: I6_52AAWESeZiPuhlj0lLKVSpz3MG4XG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

The HSIC instances of the Qualcomm chipidea controllers require the
VDDCX corner at nominal or above while operating (the vendor kernel
votes the corner from its HSIC host driver). Allow a required-opps
entry so the corner requirement can be expressed on the power domain.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 54c8fd070b12..8885f68876bd 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -103,6 +103,8 @@ allOf:
       properties:
         clocks:
           minItems: 2
+        required-opps:
+          maxItems: 1
         clock-names:
           minItems: 2
           items:

-- 
2.47.3

