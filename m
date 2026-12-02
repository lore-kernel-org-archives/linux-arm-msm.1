Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215844;
	b=w8ZmrzEoK2iVPkqxf/APBC0D1Z+yuBRuGcFjOjCgX2Go/IrTu9FHMT5EO4D04zBb/wEu
	 f5OhpVEKBIJFF33VaFXeiuYL0oVxg+XydJGtkmyEEeL49FAnLnV2ZGRyIjo4mwl95TGjF
	 9gptLtulWll7RS8xpGQWaZjYntOSuoyQVaLGuvfijyvGFinf9NyfJemb+yG7ErO7GIA2j
	 +F/WLquKA7yWR6Zm358QjTPofDHOaOoVTSXn1+TI+SM3SSr12cJxxe611flQfzYXf64xP
	 yUU8DWEH9uL6XqN5dbVmIja+12W7TkaPcgaKWkwBwoN4s8n5jp/6kasKqJX3OT4+Yjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
	b=PFt3GRjZZhRYhWPPEHSLjRPf0sAK1qn4hsvY+Uwa8uwaBHBezZhPlkjrFIHeB0SvURKh
	 fQKv9eihAfEnR1xBerXg+wLFo3i1AwbB6x5Y8zheU/qQRbFuQG9GFVS7AxYZGHSorCSiT
	 stN/bXfOVUVNz4j4AFVtPHTdni+4l7Rein8/SNUgIwWuzEiyngQ2zcuwGuuoRsbLvj4LM
	 8+gJElDdq5aMYQlNz4TNg52c3sY/ZnEgiFtvXfq7DvTq1DvR4Ha4Ytknpibfcyb4gOOjR
	 fPTnuBzG7tYuNlTRRc8PYJpnfUKWdhauZr+FJNssTm80RmRP1Uhe0wu2bZ4rsUrOj6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YNz8/UXA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmBJ6qT8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22446606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22446606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YNz8/UXA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmBJ6qT8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2C1F7a2383069
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:50:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3nhmQwU3iT8
	N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=; b=YNz8/UXAXW11ZgmVuyTnxAAriOR
	Z/eSkmotF+K9cXRTEqNUjyQlBFz38abSFdG0dEg4SRtJx9StA912XOpm1VsSZoil
	KEuIhNMst8j3sQ8wy/OsTITXm+E9CVdqyPJVy7vOG2oUOV5QVRmc0xnwbyDMim06
	as4824hDxcXlOQZNpIHupSLzkZo0k0bCaBTpxwYQb9TIgnSCKGhc6H+h9KwOd5sH
	jD4bN4PC6NGThtl0sxEGt2nZfdkBiuTLGSmx8YHB0bNx5R0RGspcSdXDbNTqV8KK
	bp/Vp+2LwmfzHjov0/VhfpMu6iDkiHJupfFUDEtMvc7VugJ4iB759hrrqeg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9kdc3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:50:43 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a01e2962a1so10449308b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796215843; x=1796820643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
        b=GmBJ6qT8TH5rSiiDNWk2r7lfVwlPLiPSntIJUyRKomJ18gRByRJkqE+1xpN5TcKQRK
         6crC98iP46uIZtYgPU8LIfJajXgSMwDqV92Oa+fI3OgWtpJPbwmsJj7H5uW3eEF1lMgO
         ea+Xfv+eRbGKOWNe7sz28rPag1QjcWqgg3dGL9Qgs1cSWPQHxiH6sUeUCm9ZGrsdseOD
         4LfwX1teGb4C3r5fbrw36AX6o6XJeEtmNksvgryUG4Jc8pCD5GjIGuayXxJSH3NS9Gr6
         hJE4ECpdGHsTo+vyqpbBO4tVrZS3jimvvsJtVONqSeIZlbQAhOBIxesya6/DvSJztPLG
         S+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215843; x=1796820643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nhmQwU3iT8N8ILJ6rzrtUCCWszlstNjmaBOQ3u80YQ=;
        b=KNy8HlDf6ZCjh4GQfxDn5hraYGzsJS3L5tojLGpI4F5IW5gy3OATcBh8XNjyXPK7+Y
         WplPXjgtEjInUFU7T6I3zXOX5EhRZhkbJruEPXVGZinkhSSYUUXuozRk+mChOylt4n9Y
         KVBuO9+x6MaBtL7Gj+mNGcSR+L9QAlVSK4bR9eVtwFROx/9KpZj2S3E0JwkvrlpqBICy
         pivzVjXO9cVAZBE8Al3xlT96PfCJ66SkkYJ6K2ZP5qwCcHP1Kg0+C2j2K58Eqd7xr31+
         BbFZsLmcsfnA+A0Agv7JA84MhZuDujZFm6heLNePvuzaZxfin/pN/bIzgThLv/Lzx4II
         tZ+A==
X-Gm-Message-State: APuU4Z9QNQhEQDrrduSmhT1+YH5Xh/+HOHgjfCKqzxUtwXRKp2nYG4ZL
	CXGhcZg/zONQwgA/5m/YYBcXunWbsUi/ztjiuHOXhvLP1bSZHEQaNet68lWAfEh8KHWu15VqhSf
	foQsunZqB8yIfNNqfqYsByxp5folgicpdYrf9jEDdajDiX86VnONZpbdCe+vpXqzsO6jB
X-Gm-Gg: AZFdTZcCWAbYsJShXoqDvndutgz9oxBvZE2+efNB/4nPUkH/xwQOoLa9FUYmPfEX05q
	UvrMUO82LAKrIY9jC5oBT56fP+aFClDLcv++JI+Pt2/T/WaObQxRIY/pULN6Q6z2WfaxVsiuTUc
	4+TVvvsKMhp84E4huii69bqmgvXFhMlGOdsXbYaesHct0/Uuy/C6p+guZviJTJ/64RlWCjyZMdT
	wZwy9NSltax87hzusZ7jdc+ORWu7SnuzFIhl0ZrDYEHELIJR57GdZxcXaOJU+uBkXYUpXunSu9T
	SzeazlV7bE3UNOoaQB3+NdIH91vMtlW7h2QdHG7wWxnQ6Qw25aX6BduBeK64i598WNdSxHkvvLw
	sZFElmeZnOWRSP4L3zzwgcXpXjtHOP3NIoK3nZtpC0FzjpIyMGP3+X+UN3M07IkJG/eiFQa9BJj
	dXWSBjM3y/nMpaQ2LsT5jDh7jalhus6g91jeNAzgZetp5LpSYNegyeGUM=
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id d2e1a72fcca58-8c87d5169c8mr36884994b3a.47.1796215842687;
        Wed, 02 Dec 2026 04:50:42 -0800 (PST)
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id d2e1a72fcca58-8c87d5169c8mr36884961b3a.47.1796215842212;
        Wed, 02 Dec 2026 04:50:42 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm16048667b3a.20.2026.12.02.04.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:41 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 2/2] dt-bindings: mailbox: qcom,cpucp-mbox: Document Seca CPUCP mailbox
Date: Wed,  2 Dec 2026 18:20:30 +0530
Message-ID: <22cdc4bbc51d3d00d6b04c765a988a9d324801bc.1796215830.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b101423 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=eNB0ysC8f4Ey8ez0YwgA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX8SbxfDeHQ5SI
 M20GFs6S32dxoOI8M/r94htwX1J7GHweIiUMJBp8Y10jT51C9w9aQfA/3+XnUc9XwfoU/jw8xOc
 kLZ/suZFlb/l3duzxim3nj0ax6j6tHg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX373R2qkZCvby
 xK80z0hbmdTurOi5djfbbuu4zc4enfzIB1Wd4uCKHvBgCr5OMGbCJasw5yAOz2VBMnzHt24My/i
 heFUCrjet+L2V3wnhRx1E2GJ0+k7rbQdbQEBazMt7kUdokYpXR9CqSGvDvlB49a6u0O8IyDs/me
 VGvYOO4yxHMMrNtBfM+CMDXy1m8wXpVhsU5wUkTQ07i2aOy0mMKWqyGl2noMLGvZnaHU4XKwcTj
 q1RrDXZiDKH9l9n8VE76ecb/IMy9m/IRS8YNpjWxwaYD7+LVQ54Iweo4XiagCy6AQAiUxS7cJjd
 n4viI/+942TERMbj9F+9pq9DDk6X2GBqeGLtteX5G0ZR5XRHigcGnqJ7h36z5VtHt+zVvIt+REL
 VnCo7+cIxr4gokley3RkDz1fr2MqHq0pgbsfnq3Cmu3bs9dWz7nP1AK0vVCShkxOWSaLW8oywdw
 Gl2iZf9hKtVh9Wgx5KQ==
X-Proofpoint-ORIG-GUID: 2GEMwQTDwHHchWsLldIf8yXRZUFWDwQB
X-Proofpoint-GUID: 2GEMwQTDwHHchWsLldIf8yXRZUFWDwQB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020050

Add qcom,seca-cpucp-mbox compatible for the CPUSS Control Processor
(CPUCP) mailbox on the Qualcomm Seca SoC. The Seca CPUCP mailbox is
programming compatible with the Nord one, including its channel count,
so describe it with qcom,nord-cpucp-mbox as its fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
index 2185920e1b5d..4e0527203e5b 100644
--- a/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
+++ b/Documentation/devicetree/bindings/mailbox/qcom,cpucp-mbox.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: qcom,seca-cpucp-mbox
+          - const: qcom,nord-cpucp-mbox
       - items:
           - enum:
               - qcom,glymur-cpucp-mbox
-- 
2.43.0

