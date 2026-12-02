Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219215;
	b=SRaR7kb0KlDH4mQK5DB4cYTPGPQFLO67Nm94b2Hc3+uA3ZQVCc9oQhMPguygqSP0Ofto
	 HNfFoT0fjV7lHoQS3BdtA6rGCXOWHm2OFflKOihDB63ldlYncg+p/XVGXnhVYk5L/Enfx
	 xoqAhlwsuwqiuMGDQ0+CFaMORcZQ3jgfgJHIYTonRIIGCFuaUBzSHbaZrDbX3XTTsaLKC
	 kSNXl+9Ad2M2o0VtfFrmPuWhlXy1LDewByyG02xygxDPTEgwE0rHUlX+jX5TsUmp+hdNM
	 R9AbmpZfUv4u6EXhuJe70OS/OZMWQad5QSl9owk4fHHFXpdDGqStW6SdzI51WFx0ioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l2WUIZiRBA/wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=;
	b=l20se1WifvkyRmTfBkB2kkvJGTyt2uHpZahzGy6gXS9Izt3QzHQDJdUhYTIfLWBGbqmb
	 N9+LZD3px2UfS+2IL2i9AOFJHwD7eh0NYG7GcBsmKXf0fzVhQE1eKfcpcvALZ/esFXWal
	 BsKnn/EyLpK8mKI+1gjx+GbjmTc+FX1/ZpLqICO9ehMWlsb7rejjzTt2SXnnLM/Ha6XgO
	 t2C92BgnL5H1Vvs7YViSgBSv+RA/ou2Qu0tK/d4bJsR9lt8VUvylCi3Bl2G7vybdnEcky
	 avzaLhIZvETXFsqiTkE3g9hvX3CZmbBsTeUOdK7FdoNP+Uw/NRWmQMI9EPKngblv4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYI6CKz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WjNeT4f+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8494606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8494606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYI6CKz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WjNeT4f+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2Br8Uo1543783
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:46:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=l2WUIZiRBA/
	wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=; b=XYYI6CKzHzwOxAXnIMkOeOEWmP3
	rwgLDHxND4jw5LXjkGVN7fgBDKqo5mXZtMXmCiikKVWnfauKRofvy/cLKSvyFG6+
	5GSpoUlc4vEjvwSfVxDNTvjP70XnT6I05pBUj8M6mdiiF1JGu7wVvIWUdnZ7Sq0b
	FBlIykSlxxZAq2/XZfW7tzB+m1p88kmrrIA6Di9YrCC+NMb4zA/MBrOcxLNaSEAj
	QTnVBYGUyyPjQoRO1Fske9YOAid+iKyc6N50o722YXrXLA9nVisHqiPJtTMoaMdO
	j+V9g65BN/6EyM0O/YR7iuqhEtWQcxy7N6ZZ0QByFo21l6vKF/NMealH0WQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq0cp9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:46:53 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9211d51dcefso235957856d6.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219213; x=1796824013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2WUIZiRBA/wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=;
        b=WjNeT4f+0BX6/Njdt4LG1RBonYbR4bbiK2DqbQJwocYqGbZWNe0cfUqjXZWz99/u1o
         FcQYTb2emYygkavqTjbo+D2zRdBNU5hGKC2b8/SkSI89fKxzfqGXO+lKQjwBlcEUm88W
         MOUDscwOY56sV1c8QzRsIumVhHr5P8PydwkbX1XTeCvqvlD5HM/OruIITnvXQy92ohE/
         blL25BtqSKPwaadnvAuHDgvHmkC6UMGGKTg5gcMCx7g9/mhPc40uEaGgKw3suf344x4a
         uPCiUc1zrrIWQyeesj+qlL4Ir5RGiH5k3JoIgca+rOT5Jj6sz/feIyYlVLh4WdhHV8u6
         jqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219213; x=1796824013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2WUIZiRBA/wBTPm4gXFVg94JZXUkqqFPcsvG6uwnIg=;
        b=ZVmGUR2McDPyNOn5bLFnulKB9V5M26aljxzwSAhDD08S7ofqLVPoaA3rHRE+aO0vC4
         ZZVu+uIdxk1Dq9vf8LT+a7olgzXtimlvsUdlpW8e7NA84vMEeupwUi3ZGXKiFT5yuIdV
         e9O9cLRI8d7J48HEBSavts5MioQwsRqSc88tALoVlx39b/JcgBdNCBW1zcq+3pAFd5c1
         y6ik18fSbrTUIjCJU6vgSMXkvc3nRy9bTiOib8Cl/X6jtRpI8VQldDiHBZCbWvxHJE3h
         ZBP5RZd9cGy7JE6BBbeHNrunUW/8UIcmcoC0z5WyeTRS7U6F8ZSQ4Ym8He+Z+lAmLeK2
         LlsQ==
X-Gm-Message-State: APuU4Z8sqjB5S0L23J1ymEFA48WQmOOJEcKh8oy4tpNzJjYdwtXbjBlY
	orQ1CmqAZIkD5QrxLSZUZifNdccr3MaSiwUbjsnbP5C8z1V4nWS2JWFVatS3MiDi22nuJGwPLui
	gevDNR+iA3eS5GazV2m86Dq/Ub5tMgTCZy1Vo0rz91tr/6p0hndfmq4GOZQjGwRkTDv86
X-Gm-Gg: AZFdTZeP8SGymy/ujO1ZtbwLfYe92fCFT89PP+3CPC9mUoFRWkuEevPCArgBhWPMw3S
	VGknqh4Rd1sXe3RZceNK+LTYi1mMDoWUkD+NPj51tIAlQ07vjkteUV7T/GOZwwyjIjGsp059tYw
	u+OUH5yWRz+kNaTDA23heTDNUuRS6ti3sTYun09UK46ptakmBBxP9M4hAdR7cOOCrKY5lDDtDFh
	pYC+fRVTYEep5gfVEUq0D2mjbWEiFSyyoegS16OAVYXCsv05h8uGN3GHZC1dRMCvDOFSOGxBpC7
	GBK8PGLY/bq4c+a0OKiH6aYQSa+xXrHRQlaW/YLd1Kcu9i/M1+eIk/5WP0+/caDRMTUTXhVALK/
	if1XRo51USYjVTWTszcAZxKRgptzSjvXf465LPeu1dLhl879wd6MgUxJ03hsGJfUeCx2AMq/8OC
	Hvad9EtYO2bALG8NmIlM8ScU2SrbSIQLtoE04NP9VW/q5bm6hftjT2Dqs=
X-Received: by 2002:a05:6214:2607:b0:921:8919:8cd6 with SMTP id 6a1803df08f44-92189198cebmr392928276d6.11.1796219212970;
        Wed, 02 Dec 2026 05:46:52 -0800 (PST)
X-Received: by 2002:a05:6214:2607:b0:921:8919:8cd6 with SMTP id 6a1803df08f44-92189198cebmr392927916d6.11.1796219212539;
        Wed, 02 Dec 2026 05:46:52 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm195957216d6.16.2026.12.02.05.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:46:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2 2/2] dt-bindings: qcom: geni-se-qup: Add compatible for Seca SoC
Date: Wed,  2 Dec 2026 19:16:34 +0530
Message-ID: <a071c5a44bb756908d52b25c7bc288510e252f61.1796219194.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10214d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=YtaWlVEBn6bBglZqLDMA:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfXxbGBHPWIntrw
 aSi+rIZd+q2MiO8rNOLwXA1BMet36aG22VhixcRdfgsEmMDqV3e4VmCPw7UfkJXdOFyXIbjQuFE
 RClEkge4BmDnchgw9ip8NKwseoYlRp4=
X-Proofpoint-ORIG-GUID: vWJzP7R1LFVdFly_VlCdl9B5OOQiDKsA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX+pdO/ixQfFhF
 nl3S8KCGdVBZkefYYHzBkTE6+8O8zDoQFvVcbKkzwoxfhkrzBAs+pj46szc5TvGopAe5zxHsFKy
 c9g05pbWGfOS+FhKARtTIKANKf3WW+2J03UpD/U9JHCflaRCbZDPCQJS6Y2KZYZhhz7GMUoo1O+
 JuWYKrmaC+DnSyURjZe2VqvscBk9WO5pFFmFASybY0S7kd/fzD2AcBNGYJdZyN4on2Kb9/krGpj
 7OkCwjfIt8PYuvukCvgXLcKQR+A80JHAdV0wfw89jxtbtgeKPGTRsjgX55XBjkJMJxskrbUjYcH
 7nszamn85HkXFN7nSVhrsdsQMw2uJsfSdvl6cFwk0IvIbWuZHmgHmCTkGxu0SykdnDbKVfAWAOa
 OiGmtpX17Th6FUNBYCxszStDTBz7EkjfsmWRnrse8oap88pC5Ek3OCjzDcWR6T58v7Lwtns9dAz
 e+AexNVkjp8nOM3rK4A==
X-Proofpoint-GUID: vWJzP7R1LFVdFly_VlCdl9B5OOQiDKsA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020054

Document GENI Serial Engine QUP Wrapper Controller on Qualcomm Seca
SoC which is compatible with the SA8255P one.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
index 9c38ba59662b..c371f3f44fb3 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,sa8255p-geni-se-qup.yaml
@@ -22,7 +22,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-se-qup
       - items:
-          - const: qcom,sa8797p-geni-se-qup
+          - enum:
+              - qcom,sa8797p-geni-se-qup
+              - qcom,secaau-geni-se-qup
           - const: qcom,sa8255p-geni-se-qup
 
   reg:
@@ -56,7 +58,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-spi
           - items:
-              - const: qcom,sa8797p-geni-spi
+              - enum:
+                  - qcom,sa8797p-geni-spi
+                  - qcom,secaau-geni-spi
               - const: qcom,sa8255p-geni-spi
 
   "i2c@[0-9a-f]+$":
@@ -69,7 +73,9 @@ patternProperties:
         oneOf:
           - const: qcom,sa8255p-geni-i2c
           - items:
-              - const: qcom,sa8797p-geni-i2c
+              - enum:
+                  - qcom,sa8797p-geni-i2c
+                  - qcom,secaau-geni-i2c
               - const: qcom,sa8255p-geni-i2c
 
   "serial@[0-9a-f]+$":
@@ -84,10 +90,14 @@ patternProperties:
               - qcom,sa8255p-geni-uart
               - qcom,sa8255p-geni-debug-uart
           - items:
-              - const: qcom,sa8797p-geni-uart
+              - enum:
+                  - qcom,sa8797p-geni-uart
+                  - qcom,secaau-geni-uart
               - const: qcom,sa8255p-geni-uart
           - items:
-              - const: qcom,sa8797p-geni-debug-uart
+              - enum:
+                  - qcom,sa8797p-geni-debug-uart
+                  - qcom,secaau-geni-debug-uart
               - const: qcom,sa8255p-geni-debug-uart
 
 required:
-- 
2.43.0

