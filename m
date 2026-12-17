Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479788;
	b=JEw0jxyegpOy7/Jj2qK9t2HFeLPz079QIdwmt+k0UDtHza7VOyyoEHpdbmDs5290zink
	 /DIVSD0GW2VvklznqAtymN+kw1STLFqfSAi7/16MDjC2uScXfwziYxDxA+x8b8ToEmyob
	 9oftHV7gtVj609LYi+t2kSlEBf2jEYx2qrRtjB8TFtsEW33nbHmoJpy8smx33gXszxiBu
	 HVHpUILxq1+k/u+kq6I4y+JEbffSpev3eTNp4t+PjyW6D3+dPHYyDzsbJNh8JlH7M7UFr
	 V8z+5TvFRNz/3U6olYg3AxZOdFivNQuUMvfZ7M98L12lYPN6DH0fhDe2G33VFArpunA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
	b=wzqUuzglMAnAoCVjsbet94NgPCTCZB7nJRNig4yyt4208n85FNjLWrNi61qwJNjMrkkt
	 Yo41dq1NVdHbXj4hfyX3xul43MooRz1ANOwmzy49kWxG9vDZOs8a5Gfcq1uFtO/Y3JYmf
	 sIC+MSOd1IpezjEsvaD5auppeEnneCxq4CkH4M3E3UtwvY34JtSKDeXzsZaqTKGZBpDr2
	 phuZa8y931v639iYZizeCGjPajqlQgT1PFKArl8+SOMOlgTvq7d1uvaX1yeDsgGay09GN
	 bQJkvqfiGk3QVHvxDD6n6iqBlZlqghJYsUTAIHm1ch0QFTS5RRIfm9Ehd9fJOLKACQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8A6606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OFMd9BqB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SwqmIXjD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b2NW263926
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=; b=OFMd9BqBQ4JmDtUi
	yVV+62m4o1o8zqy+9hLBZFYmbTr4k9on24uvWeLg++gcMQcDfO8KboJBrdIlZylS
	ji0SZVWkZc3BPMvtpaKIwPQbmmay2T/onQ+K945ia4qYsiEydKZ8nqeCWbKLhsFw
	A3tfTgHnng6AeRpJU0aBD1I5VDvGz6UbDYoolpltJXeh9FQvWofSqj1TaU4rTBKO
	QrJNaMXmaPacu4nv4mlM1XbryRqI3GOk3M3W3f6KjYkwZzxHqC5848ugE4OE6p28
	X2lAVOxvVrcNfrrnRR8Dk11aICGxAiseI68P8HQGpuOslyMp9d6PtJ2z8+H3xbRj
	cVojbA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cu34p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso249964a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479787; x=1798084587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=SwqmIXjDVnYC0qIiYM7cNwcVKI8AuJRH8XncETQUxvOcUQ8IUqAWmvDQlBg2TQ/dfW
         BD0YsvEONT71MTTcvNs+3RrrhyodPnysFF5F/6VFv/i/ee5q80wfV4pDFWniAJfKc6de
         2E8ZdIZOzMkjHfMK/0UbDnOeCoRCFgH4D89W8Jzx0gGf/udQbtFrKOle9FJdtMxlPgJa
         I6l30HTjFeCAX9SUNMWInsEjuIKpRtXISuBVzCkP+ma0cQJUjoVcAcWtkGGApgN7xnzT
         zyCRMLAqT85SryagAEbOv6pUnRs6NPB90NPHpu9FVW7W/VQMjF0cFBdMyPJs2jER9lej
         Gi8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479787; x=1798084587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=in1NMvaskz4VUZzD0vqCJkpBdyxynKaavJyc2KecGhI=;
        b=KOw5k8pjuZKkg4xz2m5Eg+fLudBFclQGDQGI9ACl2i5ft8q/JR515h5SBV1ZdXGDQk
         SG6SxfNnF9Zw5iPfd3UkTyIFawC3fWaJTDZ6Icul1yiISkplfrhqwouv7Z56hAP7oULA
         RPLXHTI/HNLOfJA//0Q58ztwv8zMPs0cyfhMlLomuvYRLD7efplvpHfTESBt0Dfu/kVs
         FkgmnN1eTogU4//adAkukGwYLjT7PghfAd7AtwKG7QBDbxkQRQUt4tghc7i6B0jRm15h
         eEb9omokfnIsgByga5kU/U61AUjp/4jWxRkU/NKlIRtJwOpsa1bgSos2WABG3l/jSGw3
         ae6w==
X-Forwarded-Encrypted: i=1; AL+hErFXzxwonC7gvL0ft1+/a43mOREHU+lKwOkZ3LTO66R69Mh+n0umXc+MLgkR4gq79utRWK1+9U87SGc4w+Nb@vger.kernel.org
X-Gm-Message-State: AB4q+uGoh0RhVGmt6Z/06nR7CWOaGcDSJP3YZmq60GwfqCfSeRjhoGEx
	nNuR3R94fG8TKaPtGUCp3wC1lk8kV9Pku9ttzLk8xuJpJrRV0EFb6oOBvNomiChRkE/e56ZO601
	DopvZ43/vY+734RWVydVwzPjwokwrzJ9z7YleEYMapOGaEwaK3ZLSFgJg43OfzDnQD19K
X-Gm-Gg: AZFdTZdLVxndkAEVl5Xn66i8+Enn1/dNltYShmiB+uMdED31pJhBa0P1PGoZEBZof47
	m0CH+g94KAqVf8WQ3GtT6WjHw7vkPKq5PYoFWiDbUzfv/s5gbeO48Fglc3t0HgE76ld03Zqz5Ta
	E10JjW5wkpA9NEJ55N4ZH8FesrzkBn/+vUsKV5nurb/33NgBssm+fMwI0yPiPhDe9lOh2A5KQaj
	nd0dZakyR4fzaGV9Ke4CryEovFUdj0IYJbz77/FhC7qeFq5XUtoYaqjgKI1n5iBC7DzUm/s438V
	jUaRie2R+5k040B6rfSEm+mtyFYDroFR3WQTaMRoGr3v9/qaugQoGqQSO8np8M1vFsnLLf5dRmJ
	LpHqEfbIRz0irvOFm7dlejw3ImbCPFphHdJahlODu+oU23JE1dwgzv5eJmX80jn08KJgEwpwA7a
	pyM86Kjowd
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364807a91.29.1797479786554;
        Wed, 16 Dec 2026 19:56:26 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b9:6188:405 with SMTP id 98e67ed59e1d1-3b97017819emr364773a91.29.1797479785960;
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:25 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:03 +0530
Subject: [PATCH 01/12] dt-bindings: clock: qcom: nord: Add Seca DPRX
 support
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
Message-Id: <20261217-seca_clocks-v1-1-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b235d6b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=swPLJn819pdep0cUObkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX5ww899MQ7t7k
 5PLdGOQrhaKiLiab6x3/hXXqc5v+hafvytePWNRiCmH6pVlnOcag83GtUMbk+h5i9oki7q9krgN
 L83dnIu3BcJ0MdjqgptjySzIadAuW3U=
X-Proofpoint-ORIG-GUID: QEBkqs-NElLPaKDBl3Mt8YuocxSIpYkY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX0/4Vjs+DCWGf
 yjdy2wOqQJcf6xFdatS8pvIsVc1TX7sfK9IW1CpZT34Ag20lCFKodhY8kP6Ft/z+QC5JbAUyEhH
 pt/r5tSHWzCGrgsdb6UfDOQk0UzL1QfDk5qC5YbXiNVz4GHZtUUSXj9nSFxJkzv9OCQZZ41Ww7i
 RZQmTr1LS5gLd3I6gPHUGq1qfH1ucmHgHoG5sl/PdjiDcbgz0mPAb3/qjSQG5GDHdRbQDm5H7gv
 QuBLZF7KtWNPqBcQVCaLNWI19iY5DrC3ahzE0DDyKItmt3bG+K+hbb5PkR2F4af/6NrWiUE4NT7
 J1z2Td+kE8+5+x7qRWI87OSOKy5pSd+p6GtAxPTDchAzCIOxHGGwr9knQlswwJKYBYGafaxqh3X
 v7hDTQTP4hAq1hG30ezCYRbwfAQmnK2erG4bSxLtdjaIQYJ/vvHCH3hZJbot2sTv3aHLEFhYrDX
 IdtNz33qy+rB3HB/L6w==
X-Proofpoint-GUID: QEBkqs-NElLPaKDBl3Mt8YuocxSIpYkY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170015

Seca's Display Port Receiver (DPRX) clock controller is the same IP
block as the Qualcomm Nord DPRX: it shares the same register layout, the
same input clocks and power domain, and reuses the Nord DPRX
clock/reset identifier space. Rather than add a separate binding that
duplicates all of this, extend the Nord DPRX binding to also document the
"qcom,seca-dprxcc0" compatible.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
index 1d5d6f89114885aa4faab565dbb8a6dd9b3bbf1a..4f14fab80d7430546de33cc41c61702224d41376 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-dprxcc.yaml
@@ -4,14 +4,14 @@
 $id: http://devicetree.org/schemas/clock/qcom,nord-dprxcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Qualcomm DPRX Clock & Reset Controller on Nord
+title: Qualcomm DPRX Clock & Reset Controller on Nord and Seca SoCs
 
 maintainers:
   - Taniya Das <taniya.das@oss.qualcomm.com>
 
 description: |
   Qualcomm dprx clock control module provides the clocks, and resets
-  domains on Nord.
+  domains on Nord and Seca SoCs.
 
   See also:
     include/dt-bindings/clock/qcom,nord-dprxcc.h
@@ -21,6 +21,7 @@ properties:
     enum:
       - qcom,nord-dprxcc0
       - qcom,nord-dprxcc1
+      - qcom,seca-dprxcc0
 
   clocks:
     items:

-- 
2.34.1

