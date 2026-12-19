Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678861;
	b=RXLPeeiqoaaJEtyRdsyQ2qm/F2Ne0Ai3J9y/Ry39wYfYQraAnpR4Ln71H69IwpDnZ4aL
	 U+BdmYDnvz8vH10fYZbnhe6a63RU7119J5BbqPjCLBGKsvrhKvDO+b4s60G+73Unq58/h
	 8XHGA+a0ldKgFSIyATYpWauhQAjeTkOGNbXKBZ0vzL8qI+HvvGVorJ+y8HXrs/en4JRZB
	 u8LOT+7MYUorPIsP4n2A7C9ANCXeq3enwP6TbxxCAchJY9XHnMcfOTeMgAwwGFN3/kSGu
	 N/BZAL6QeyTixKBfIFAC1kzfqckorueFq+5n434Vc/uGAnUTl73dEN7svSgOReazApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
	b=O5HXAwaMmFp3T41M6wOvAShIoS7+1kB2XhV74SedI3rwb4wjH3iUD7m8uduXV0uMcVgB
	 0szCIWP9qiTMsnpKbYOmarAUpDi7Rgx6tYw5D1Bckd/XFI56caw7ksZguCWbvG5Au+xnm
	 pIwOOIdUzsjdklfpJoluRMbbnhdLtRAz/ZTyUVCUI94WGVBJtRXprWF/ZDkDmayRQU4ua
	 2yuKE0tZ358P5ZEG9azgYwfbwuVpSM9eS78ufe7OmRlyu1yIutv6kbwK9it9LD7RpSbBr
	 FZB3JFPjdxEMLZ0OlZ3uVKQ10lGq+amrW+UCUDdKRJyPIxGv6V6chtvk+wPMdkitwJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801EB606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801EB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uAFO1805405
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=; b=Wy6M1fEnzO6XQeeI
	UZKotDxEgRVrwR730ydv1ytIM+yK0g1wEDnqrNWMCSnY/FtwOurUatWwoC7Q58Bq
	IxNWxJFM9uJoEfNyGRE4NdZcDaQhFSL41GAGYI/zfhFMsJzJRxeCQ2Uk0/v+ZfKA
	R/ZRFWhrfZPK+sy8eaPooZxMV4aO1tQJl1UqfKf6nMk6ElYow2z0oMTa2M9hxSPx
	ysVZ2nd/21nCcccrjDdaWsV0x4jWEzubc6L0ttATwjn0ObyBe5i1TbcSFq1rnce/
	NpqhL5vkWoWvGTdabkxqYqClB4NgjlAZobmbZ+Zall7CXrsxZrCnl2tuUJXph6a/
	TUm/nA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so531075985a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678859; x=1798283659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=JIqpWrGLgH3tQOHiWA1HiazlcN2+yxVYYdMNGkIK0+tXJvak63B399HwxMuXCqwsNk
         mqqXeQJc9CcsVxBafGOctelJj9NCZ5OiC2h8+BOBBVMO2cOBk1Eq7opigBS/cYDKZFek
         iuPNshhtoW5zvTSCX3Zcmsv8QdcD35CBwVS5OFZkJ28x4RdgDOkwqdiwvYWO3SJUf/t1
         76CAaSJFWzvq4hlqX5jpIzYKhu9jhqgJMXjwYAiWicwCiSrwF75QMNtOIu5LYA3hnBZI
         j2H4JzmOgzkGxJgPbz+DFGKWnzAKeisnpBxs/kyE9bTJ5TTza2iDT5cRLfkIgjRFe1pe
         HRgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678859; x=1798283659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=XJW15DTGJPjxYpJElW/cdz0M6k+GPaqbHZocc2l3sQJ6gm1T2/3HOFIiJKGCNHC4jR
         EkJhfEYq+cUHj3DEP4Lowca9F+k2Bt1qWKapP3uzfvoBWRSPfLS8F78urie1eOXiFI+4
         xb3XVO0M8LwbdjHKwa+mEZlrH5sHzWOoPcLSpY0sLMbSgA1O0Zp/k3K+oIhTT/a+hImm
         8YC7yybo9ZzgKyIfJpu6ZH7Zlz7tlYLXc3yq4F8o2kEi63AcaEFAR6/EFTOhX+h4GHUS
         wxYREtAp2k9mxOsTkj+0R/1+LN9FLpYayveWbxgxLlLIiRKyf5rjegoz0GX7aeSujCtg
         kFEg==
X-Gm-Message-State: AB4q+uEpOwHGUspjZc04vYenyw2uIcjYWHpK4TMgeNWtCMb4WM00AV25
	reBsUcT6m9kFEguDpVraAn0Z9FSac6TxeJqRARFkY2qPuWixzb6TFko7SaDCaHpjOO/avYT1ZPj
	4Bty62hYGcTsmmn6yp+YcxeEIH0fnzNQxX5v42429gZLlEWvImaMAWozct3QG2TQ2ObXq
X-Gm-Gg: AZFdTZdKPbDvz/tciZaLylAWur3PZUK+Nt1nkruweqMf0oBlhh3sJLvhAetCdbZO0+4
	yg5nk+pa9UckRbx4dPt9pzjk7bB1apHkqKClM7g/zciO2cZBT/6reO8h77MrYO4BZXOzwxpvsse
	ZEAdGrDg6Wp0tJ7S4aGsbmUHVY+xOIRQ3ghqQX0xG6cJ5eI8G33lkYUYeDaYWQYR63AB1dLLx5p
	ApsreNIqkbGMUNSrXPf1mMHkLjG7XMrvUErsxnSmH1t6odyWfHTRh9iFJIRd12Ipooap4m4ovLE
	Abe3lszXzScde11OFpPmZ9Ytxs48bALrxjljtsW8s3qxr1ZJAxG7FBu119ZCdNVCd8JbZS4dJ+b
	eu24xORMFH44bIywj1igqnL/4Xqa9wn9bmdrJeFoFyVTOK7nj4+6gHWKLKB/KkfrWPJvQG9+lIv
	dh6cBuYHcKqL7tVZdjiNjoOFOZyrsej1IpXUo1Pi9CC9iEZhPGBu9ORz2WnEYF8hgkkiblewMY
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227203885a.4.1797678858954;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227199885a.4.1797678858513;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:00 +0200
Subject: [PATCH v2 5/9] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261219-fix-8996-venus-v2-5-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1008;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HiuJUJgMTYHjcMJ5cQTAo1xsoxIurNXP6AcmiYWBgSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb3zDBQieJHRz49EdRsvbt463uOFzC8ib2LE
 SlZiXML4qyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9wAKCRCLPIo+Aiko
 1SfyB/wKW00ApZ4ZbdrkECpwLre4lH6vAZtzuoX/ThDf/9+9jFH84iJ163GNF5BkRpNPZuZeRbe
 uDGXvdVVWvD+SdzMzIMkKmNkrKCtXKkvuorHXIRcfr3TogYt3JDNAKLHbvwcV+WA51xO6jjgYB4
 Vr7bQh+H8PSMdrsXsu6P8jatQnRn4gwYRvjJshk2u+Pr5m0KgjXJlO3NlIKkvYof15yJTuyyMaY
 gBDyaw0eqC5wIKGC/ySNKetIVKh4K3f9Z+UMeEF+IUX57UlZKRRTGygKK1auVdHaKeBCmzqt8ib
 ObPkE5xis5NLJN/ZDJNxQycp9lFjQuSo9GW0D1VAWehK6Z2l
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7XTIyIM08Qle
 xy2wxIsNjJN1NPyrEwXgMXe8jdxN1EVBAfIRdn2lnEyq40iXTY5q7meBdLM9GtpasSiuZNm+XqZ
 F7Zn/WRI8yf9ejwLnHGiKoI04jMJODbI4GkM3zErRBMju8Up03jRbM0Xthmj9CF/eLTP5c1SCJ6
 x29soWNRkmqXyMQRznNbFrQLIfZP+mYgku6lNRrE+Cr7esA85yBb/0Bp+0ffHufycC7ZNG5PFBJ
 sSkMStIVTsLMvpzkeg59iECfmO2Go095QN849xtD/BK03IXPHpfZbWKMBluqITv4KHjWLD4SoJh
 O4qVwgJ5hrk8ABC654NCJZoiAz2L+fJoF5XXgeCEJsFxw6XN2dvWbmaBhFXO+OWorO28FMIwCI6
 JuMucBq/Q/DgDql7LsJX2uRBLCY4ghJsN/x3ngOeooqooCKJuXSmkyerAyNI9IXGPIgccc4zDVx
 eHkG2j+HRd2YUNmfvsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXxck/7mu3e0lN
 GjMQVqpivxb2vSj/pOYAtNoe4FxhsB4B+M4aGPPFXOya59FDjyxYj5pSIChBRzTjOTLvQSNjv2l
 ATsXoUBTZBuiAIE2pqpIfVH30rUZpE4=
X-Proofpoint-ORIG-GUID: HtNYbQaZGvwOCcmVw46s_cgNGebe6Tg4
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b26670b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ye1-AQZY4pPdSs-6Yr8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: HtNYbQaZGvwOCcmVw46s_cgNGebe6Tg4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..d1d68e2cb6a6 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,10 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

