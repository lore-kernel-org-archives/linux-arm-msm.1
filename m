Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397678;
	b=gCNF1O4m4CiU/apcXVoHKUqUy8ynKl0dtdLq4tNiyzvhUCgSNLKqDzultQOAUiIfuFmy
	 dRf2rqA/dYmJSulLA/4K5cJEr4/UniPOeov7FtZMpmEtnmu5CIEcdtwPF8zyAw8fanO5K
	 /sOQuFmYUtCoQj4Cbzkli15ov0YYYR1yZ+pofEAJ9rhzdo8wsPBVIlNSf7LdMS3/eUFQ3
	 IB6XdV0g2Z6hadpfgjds85VXsVfFsTIb7Ago9hgjq3yKpWtsK8sM26vwV/cQptLBsuyZH
	 V6MCkkjiNb8GVbyQBYRMg80djzGUdfLwZs5OueUzE8dQGWeGZzfDN46kWbF9nEdWIHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
	b=ftrk3dOFkH9XYEYQeNTYh+VrfJrf+C9W9+G6SHd7qJkZKVNiHFymwVHHs2tSOhy5tvov
	 rq1AZYvTsy6+AE6LIRsEPu3DL8HL+PWPTLSppxO4H2Vb5h8HMtfnQ15mH12CvQfwQSftu
	 Vpoz+eyBBJWCmyQ3KBSi5rh+ptyXVDGLg9RW6JYO/jmhZ7zZILAS2O7mpcj9qcaUtV5K/
	 COuU8bCORHdE0qjj6JfB3/Y2z8355VHKeGbCgdWpzuoRJI5BunURTU/7Hy3CyWHc3wAVq
	 ZjGx0eRyxcmhxdySj3nLXJSMP6SBBLjh7BKjyK0pc9iGVqKGkZ4Xaf+Cqi6JfeO2Rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h/DyiBFy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F53606A33B
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F53606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/DyiBFy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmAlB3015569
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=; b=ahjaAq9Bx7NYpESB
	utOQ9BMIOOp2AQSlpQ6YlPoMXj/endcmwl/zJG66Dv2naPkESQ9/5h7nm2F+sLQg
	W0fgtetqiMk6p39BRHSu9zhzZa0LbgEPkUv4BCFtyhomP9MyRA0kYIQa6vRyKvJ/
	ojIzPJLEHjtBbGvRh36bBOlS64pkj2h5JC3Bl6qVj+oh6CZCAI9+YRUwo/QVfvsJ
	Dj608/xTj57vdZz3+0vo4Lia8poQjbTzP8N4oBaeM6UtNLCbM2Nq3xpJttLLHUjR
	hjQTDQZ/vUeqTEup1DeM2Iv26l1I7z1Mz3AsSGKFJUF792v38eakmximqwX6hVsJ
	skUAOg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfjwwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so959077585a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 10:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397676; x=1799002476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=h/DyiBFyGYOluZQ04iVicQCVNOGSKj97Bnso+NeMR+PbrlsGJO6pbOHN5Zdkd9m66Q
         8EKwVs9ksmigV707QMySYaVEAVWeB7qEKxSLSCHB2ilJt02L04H+MvCwLBg6A+g5urMn
         x2nOpPpIpHJwMhPFDor5h0qRMuTJeRVErlCu3YkDBDplv+1W7GsL0geTm+tPHqWHha63
         tMz1uqJ/UwXVzWdOETraBcdfiu5pHCcnfVRe8IVmAeeEPBRAjDSh29LrAycczinv/CTg
         NKDrVXP943u2wunnTwmoSvnhQ5nD0uzJ3ydxotkRas4JHzYFrWGv3g2axGSOf5WTIUAp
         jLSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397676; x=1799002476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=cFybgyzUdhFhTuw1+Xq3U3eipPC1U6aYgegsyT1mOWypsmRLOfCYMQ+smPIT8JaO6F
         rNhpurc9N0nCEHpo2SFmXa1oaL4oiHm/jJsEpZWsUFddYNZ7bw7PJHOYPBh6JVdrzYZh
         99V7dbyKd0A+yp57Ag0+Sabai3EJKu42OA9pVHgLapYMrUuKnbnZzYji6UBBYB1Onkbq
         qjOooimJVGRUqZc9jdm3iKW4m9n1SkMZ5qPrCEsh0Ce+uAYY7Sv/zFTWltbXjJxjl5Fm
         i6Qo+A6KZv/cOft83LCnkRpkEkZzH82Ss28nZVY6Mr29VTV0caPnrYi8xv99nl+a0gro
         +7Xw==
X-Gm-Message-State: AB4q+uEYhM/IjFDf+1Dfl3sU7cAErnvLEL4PJtm9Zp25+LXfTp3x6RbO
	CUFT2I9U0BfOtKxi3rUl1zfqqPrxzGJlTYjEZGDSF0okqpW+6ZT/gVRltGCYL/YYaxg2w6mMbXA
	oL0fHqTQVjHs0jLhOlgJukx8ZQuBPMWPP6joddgAHHSEMCZ4k6cYNJ3nWME+aomtnEj3q
X-Gm-Gg: AZFdTZeklvK3DKaJz36AR/wvd7CclvqCcCfL9SG14Fxf13XtUS0vehBuYxz4MbfGw0O
	fyVtftmpyE2yhYZE5AGOVIyqm/AW4BjnoA+Giy9xUa3hYLdMWNDqp2MJN6SpS2VW7jfpx/NZjYq
	S0sSS2vl3HRUvHaSxx478Ckn1FIVafMZqlbC6eOAtT6pt3SbeeuLMpzxlnCWSBBpnL1Uy39KEDE
	/bW9CrQboaPdZzRnG2Jq8jA4EH67M2/5T398YiSyClw6/ZfBLVo3PRDyPyYz5OM8Ac4ZWa04zLD
	KyK8/0vrlM0/j1UMIt8IgJRhavhqHZalFjnGWM7LYZFIt0puqvYZdN/9zws1niFa3gp/hBSYcEq
	CH7Lpy4aK54pYu7jyFbRoyNVhkWsjxYNsYBB4Bca6zJvEq4eBfdAAdNRGVo1QdGh88LeM/f0K65
	SPK31zk+zGLqnrfX9V9ZQcb9cmDExKMZWIGq7QoEXspTVd5bnSCeBvCenHjzFfiyxefqhzItzo
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242189785a.45.1798397676550;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242186485a.45.1798397676078;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:04 +0200
Subject: [PATCH v3 3/5] dt-bindings: bluetooth: qcom,wcn6855-bt: document
 WCN6851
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
Message-Id: <20261227-sm8350-wifi-v3-3-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PUZXTxzHbTabsE4dNNp05cz71cy2QmWQQZJQ2IaC2uE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Ur4+19zN3U8ITDW34EPnkQezj2aj2tRdkP
 O/Y5Q2oEwOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1AAKCRCLPIo+Aiko
 1aNeB/0QfL83nYdbF9LRSRNEBHPB40ii7eZaP9ONcJ1JfTBrZ/HzoRiR0sAbslIv9o/MhclVSlY
 /ryDlFBf3WWE/4v1H7JmzB+zQBteKNmf4YDlx54jQM5YN/D3mbtCyOko0CrAOjdMCCrEplQIZ7i
 qOMOLMHt/Yi5qIkkwwlyrOrXQuRt7JakJui2yEE7c3+ChrkILjv/1oe38fzb3Y+skI8ogaQMtkz
 339tzI781dmlhmXcuGb1toDljWMbO/3celsVNglt0u1QAjTKGTNmUrL1s/QYttn7EFrkf6pMlEo
 cuDpBw7WSCWpshU0tXDrEUShQkablZgJjxkNxMWTx2RsLWen
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX5QfDlZ7bb8ff
 FAc/HAi4IgRIiPsjS/HH17rc5c0953IEqsWV/fzKsjoM8pzJPQ6pHNx8I6f7DvMs+WeDreFCzIz
 46PM/e71QwEJmqnCfx5FWN3DoSy4F2oS09a9ucBWTxf+pxX5lnwj4WbFuNh9Ro9uko7QeyZGdXe
 p5M2pPNSBEM/s6msYJVVH26xMLRQQow1yJGZTc39Hn8paqvrVlCICU8bKnBNuJztiXxg7HNgIPb
 TfpYkMgLhdcRYP0zp4/KI+3sSVlESys64ngZC6GdZkf/kbeoDg2hLwetJGu+0GYVwemBLBnZZFr
 SprtqVKia6re7O/dPDGCxyYw5KZqJkmjL6y93hDttFzWeJ6rlwtQeLfDmbGLDCub2N4fT08jPgY
 /AaiQstiExfycrTk9I0cJP6qETPh+PE+oWrKGtZ+jdGUmBtf3bz9+baB55ml0474yEkwQ7s++Y4
 V3m7lEx1ucUGz+5wdUw==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b315eed cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=dvh2RpXz9-UaKh2pYLIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: FmHYX3Bk7nwHVnrDx_OE7qzxbDefv1EZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX7YGBn1Nqhf1c
 FlTVgPBfrjXAMZn3VydBCWtjIo2Dz0T3nJNOMNZC982xu6J8szpVE+bw/JLidIkB4M0pp/e+7Bl
 aG34GZB2tKUs//nV7nNAizOr7rGykyw=
X-Proofpoint-ORIG-GUID: FmHYX3Bk7nwHVnrDx_OE7qzxbDefv1EZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
index 0beda26ae8bb..ec766f40a042 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
@@ -13,8 +13,12 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn6855-bt
+    oneOf:
+      - items:
+          - const: qcom,wcn6851-bt
+          - const: qcom,wcn6855-bt
+      - enum:
+          - qcom,wcn6855-bt
 
   enable-gpios:
     maxItems: 1

-- 
2.47.3

