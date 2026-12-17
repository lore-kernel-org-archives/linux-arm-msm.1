Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479801;
	b=ddgV2Ky3EuEpDy+4w0u0tBuMWCwsqwj8rcDF5EnA9LLZWpTEqFIrDh3yPSXre4kZ1lGr
	 ZuDHPlDGd1LXtWIaBdsRfziHJDqSGFWony7BNEFCWPuMElQ4x3sWkb3ILEBG/mFausC2v
	 H2BrPUSnn4Yk2X+7PwlIhtUK1+NuYkucs47vNGJaQDT7SqKYBCH1f/ajpDGK1c2ANaUqp
	 BfNsdJkhe+nIlEFApO+3K4fADWWxT9Y7+W186NliNfn304vuc6cvUfW/SdH220moZSgUh
	 66HOALWE6HetGwzh/6VPwZd4hskCIEAiTeBo3l6zUZ2ZQK1iFLYnQhv1j4tyEZePMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
	b=kIYnxe2aGpGoCK/GFl0uK7jpO+7FcpOURKYjH0mPSM/uu44ME50LQWFmkNQ0z94EGuFY
	 M5rpUFw4IOrTkU8hLvJayrsSv4snfhejm1s88HyT+3DynQo24objgcPuXib7hEF8KNS7F
	 +HMBypcAtYhlohiwE5VDKGyWRCn1bMXzY/qIjo/Dsn6vadKCPP+697cJgu9LCzFz7Mphh
	 v9xe4AIJ6bwxdzoTIzjUjbBX2i2+VHMNroNAgg7AR057Ra1nC5fZLTT3qQgiSZda9Tu41
	 TDyaYUN8gj/+Rtqr8sa1JDiMwQ1m4tqTj60TliOIX2kELxMXZ2pLqn+Gt9wkpS68thw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E01606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E01606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bSsA2402233
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=; b=StGZwY9JFoQyUuFm
	5hM+eeUIB7efSXnUntbbA0s12fSw5l0duR0ei6Ka0tMKD4aEZ+A/5UbTUsTUZcLR
	hkyncacnZfGw5hJPPoSK1H5PLVs9TgmOWj1GtCNiP6Ae4Nn8EwvM8upkupa4sQ3O
	8ui32mJd+VTVUEB8YJLWYoCkwis1cM9K2PgGQNWhQOxbJBRu9i8zAsmZeEIdRf3D
	Zpn5AGZdIF2yVuZtpXkcuMPuiEYR2if/A/lV3BtG8U0pNAXxUC4HzWd0Vkjvy+OG
	ak6MFIMRn9hiCgAZMeIan2m8Gh2jx9EXh+zk/KIZcWzi4JjB95stCPTafUlc3W7V
	un1Grg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgg50m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso301892a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479798; x=1798084598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=UlfJcfoItxLOCLnOa9qWkbwd8t5kTtBLnguR4ksHm0PJWhjtv2NYgMuNt5rtthgfU3
         1daKWc63UMNGSaiJ+DWwQ30/h21ue/Cv6WoTu4t/uIKt97+O3i+ECOz/jrJ1gLvvnECF
         y5L6KAPsiNev9A45degFqqnRkt9ar79tqX3LhGclQMStBLCf0GBJ67+EN/mu/uJWRGGE
         tTA1e+LeHLtLOff499Bc56j42Jgi/vK7fWRS4Gv3eLXjAyanhpn1jjQAFQz4dq/c8T0L
         0mCkldC4EBGyLZtbwqMGjWjNUO6UqGTEjst7bXxCzZol++v9A/L05o8lBGnY6AOAIoTD
         RaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479798; x=1798084598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=cR/nbMYtNebWKiNkgAOo9Iq29rdqEZrNfjGZmiwU0oq4DVgj3+ZhEWkCmDlkkR1Hr4
         N22bBeDnZhzUoZYKcpm7V5ZmYCxD2GmdgsJ1KomVJFlGnEAwPRTdt5RsNc+20R1uyShT
         PujfmBWuTIlO9T0N9UgJ4y7pTl5qUpflJqLYBwG+fezHKVsRWlWs1S6OmCxAp/k/3csk
         RkwzhJMHog1IXlaoEJ7FSur+ZGs3V2PNouVu7CfwXSMrD3Om+YVz0mvO0FjBwtwBypJl
         O5SZA5wl08BCUtlnVwn9hXJq1LwYXJxgCgnyS7rE0/wLmG0bGD8wOLTGTGcNQV3yAlHw
         z+UA==
X-Forwarded-Encrypted: i=1; AL+hErEjJllAkiQfFGnJLiUeXgGkXHwDtlcEiyWbh1BbKOewHm8MYiJFtwsLHpu0QxAt1hfJpHnA4zHNUnISovgp@vger.kernel.org
X-Gm-Message-State: AB4q+uFfOxu+EPbhCoeKjcseY2Qs7EWnA5OLfuTu5ceDt0V2/AVZi/cI
	B0cRdhxb0fOag+nK3mZdO5GquHYjNpKKt0bHSJNcMVgh9QWgXE8nPEt6xx7ViA3QbZjp4b2BWm3
	d+5JBN/MlC4bTXQWbeW+d26/eIVnrzGHS23MMtzjImrq+FIRa7bCSxC475XyJqM1rIxtr
X-Gm-Gg: AZFdTZfwWAnthnUt+5mUDUaT979Uam6luTCVnF/NkKNMRKcOVg4rcIX2uyvORg/+AKx
	LVyEOF2oK/Kpq1qwgganDmNKiXOhX4ZTXR6AyHp16NtIMBS27c1O1FuTni+OL1daA4KpEmMFjXQ
	gGHtPTUZTn4l4QfZ9OqQbqexkNHZI9PNsBzYWJh1TrlzeAPgKJfXTxGurBu3C00q1zwN0xZak+R
	lLG/86DzNyTDaoZ1zrXwnejMSoroEZxANSzv+eFN8XxkYzWnFwzlpOTHiojhgy8cw7r45s8/Tfv
	1EiIIJEejIbnIz/xkMVrft5yZlEriGU4GUcO7mqIlW1YITIRN+ijoWPVs2MH2luJAU/fAXZ4xxP
	LDUm9AUyjQRRAbeGMiWXN/TDLcFlIJ1N8/zCHl77E6R2D/nUErEopVdOTOFc7aFCd1EgjxwJylS
	sNyuoTbsRb
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353239a91.67.1797479798372;
        Wed, 16 Dec 2026 19:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353224a91.67.1797479797917;
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:05 +0530
Subject: [PATCH 03/12] dt-bindings: clock: qcom: Add Seca display clock
 controllers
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
Message-Id: <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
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
X-Proofpoint-GUID: gZ5Y1k17wqD6tr2rRqM5w8VjijFExEau
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX+VLg352wFY27
 1tyWjO8ikPpF5LFhmXDHIKG00DTxPObP49PpnHY7zf1OtFNv8eJfGZL2kxewegLRi4VqV5BtQKj
 KoBh2KbWMShLM/Rnxv38lIcsAURwI9LFbZtqMmsAWVd8Gs1Tqx7UCvrA55TU2ZzxXH/k1yZA5Cw
 e55g1aIi/ZXgAkZX0PAhl1KqAmbvAby/ExF/NWFbWHksRO0IAWfIYwMnTQhQ6AeUkWgBw8Sy1jI
 SGVOWuN9H6FwcBVjQTCbCkRoEx0Iva3ZL3ie+ul4IzgMmggdrKCkpAwN5oB0SWBuWepa52x9aek
 qxILkqR5Kyq2sdmQAgpSGVMtQufyCX8vcn8h/6CVbBXdOB1QMQy2yDT172ELk0OWR0VjYiwh/eh
 jjNqg8U9mnvOzWXBfkTcHepXl/rh8OazPr9lQ67nSmpXS5Xn14vijZ82YiW8RiPLCdD2pgnJhnW
 YiovH3flWj+27m8zVdQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX6kd+sxIAh6o1
 2/QFQMNV3Lq0qvHuPrHztOT1UxysknackwCSQmmkG19SFS8yh82Ge9kVloi7UQm0/vZoD6v2Z67
 B3A43hrywqPMlP8WtlMXsUUJ1BHgQ2U=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b235d77 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=cCJowmsVNp1gUWugTFIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: gZ5Y1k17wqD6tr2rRqM5w8VjijFExEau
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Seca display clock controllers are identical in register layout and
clock topology to the two display clock controllers already documented for
Qualcomm Nord. Add the two Seca compatibles so the same binding and
clock-ID header describe both the Nord and Seca display clock
controllers.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..b9a3514bc599fcce6d764ad80598d2baa95cf5f2 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -29,6 +29,8 @@ properties:
       - qcom,nord-dispcc0
       - qcom,nord-dispcc1
       - qcom,sar2130p-dispcc
+      - qcom,seca-dispcc0
+      - qcom,seca-dispcc1
       - qcom,sm8550-dispcc
       - qcom,sm8650-dispcc
       - qcom,sm8750-dispcc

-- 
2.34.1

