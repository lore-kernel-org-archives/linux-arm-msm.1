Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397677;
	b=NAv/1UFRIyBU8VrIooXGoienKWUtOpJkbT/0WRBmvSpE942aeikbVaY6s7hZ/74hOXz0
	 vYbSeEZ1bpmeozhaC6gvmGmxXg8PurKFfbdIQXr9l5X0/ja5OdUL5TF3hevSI6pwjh873
	 uHHl6Nl2L8siUfVqo1wqt6O3irOgUFaQVwdxRnFVN6b0JH62PMROKSk1WHfFfpipgM7jR
	 TNc9uGNcBlX/+uyNYQRnym0s3d1XI+ex4tJ5qWg54hJd+xF+uxHCpCirFaB/e1aRalXPl
	 TtVKZotlzW4hX7k0C8d4zOGsLsqKsD8cM76/ELQKR/x66YwvtiEpJdfCnKkia3Oo9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
	b=EDmuokCFNsMN2dYDS8pp6vaXmnUXUgUdsXyh3u2EDHcJ2h5fQo+KKehNQsHBJJo/OGbX
	 yRE5PrZRJTX0QWneY4HWmS3gAPlSI4gQ/EptIJ1SF4NNmshzytihji47YMST+c5neBP8c
	 etEacFaTm6Y4m8u34HIo+dyeZJWKne5ROZ7SAcQnM6Jph0zMlz8QtEw8j+/axFikpWSyw
	 tIE7g9tJwwKJHEkMT0wpJMvRUWyyaQ2GCgnolK2+TZSBlIgEVaLC63XVCN5vk09T5acAB
	 Gj06UmpltwbPEfh871gAe2w8drVz2xr9EJKsxFUg99K+cK/N3t3RJY70PxvqMoSwpAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A71E606A687
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A71E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFJ5wVlL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FcC8qiAU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBm9gv2222412
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=; b=CFJ5wVlL8dhx4Cww
	TI20g3e7dl7FLxDv185qBbcmHEuV6A88pL9f7qQSsdMJgb/Nk70hE8iU9hyveT+j
	YcbkM0zpWPNw/noQmECM572kFGbbN4DvwUuA8wpO6FD/DXUNyK0kJJff/8zf2eBs
	663CZGUQOIDDEMnFD++pnRsKbX926hW2KuwFeqdJWqwy6CuEavembS6q1iu0Xjo5
	JnAtn/56cDBo7eyqW+ciYU0AMhBcMHIvI67mLd3R1NHYx091OgdOOhcUlFy4Z8Gt
	9QOGtbytCbO2cmoyFdkQkmaAUE1MCCwjL/BNEoW794Nhs8wAgy2NpiO1HZDBSrZw
	xeeJrQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjtut0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:36 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-926500e3e64so89018416d6.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 10:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397675; x=1799002475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=FcC8qiAURou9rVUtqT1exAri3wPfe0ZCjLOhjLPSgr3qRnzWtKvIc3siXVcHdaWUS1
         5VgBTZSGF8toG137Fxr0mDAlp7gvEe7dqBmW/GAytxS7ukELJ2oWCmIktt5Dh/dEO3JO
         4yzyFHQl0FjUK0g1RlK2q7CEf5/x41C5sHMeHgaGT1V+dH2jlM8ZJ41umqEE8dJZ5juy
         C0DQnKj4G56JoS0ffQAIfrTF3w2zTSLsf82FHBpPLgkLVimmizDWp3uIFWecRRHCTpGm
         BE35CJDBGkWR5uMPe3EnZbnR+ZGwuwZt6CARN45YhPA8cBvZ2DdfRD6U+plcIgN2koog
         GoaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397675; x=1799002475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DWE4iC5OOK8CKVZfPNuXHKu0CJYRiXh+CbtvVVWz+wY=;
        b=wCmH5pqjydIoA35SY6I4oPnsL9FOrwERHUWy4mXUMB8pC6uMxiAWnVfj2zD75xnjyU
         dAbGIKql67S0QsFOWuGyBoG6SzJGHrotQNQJ05DN0eCBs+U40npN379yfQzcrjCZvzHN
         smLsx1aq2EDHuuVj6ThGMIDcrBwX2eQkNDr/ocqhSLLG+GUUq52GLlv7jXap02RgGuJT
         Kwp4CCMs+f9bE/DHJ2YzN4r5vdexKjk0UVgGKWI/JqutQYCTxARAG+l4U5NiCXRdU3WD
         uK9TkaWfMr7wigYf7tritl3NJJM6IGrrVNSa67XLQIHKl7TVVz6JDhoHMbbJ6TpgoiNH
         +pFA==
X-Gm-Message-State: AB4q+uFc6wYAB/2VbWAdeb18LCbyYNvURgWaA109MaoX7T1smUhz43hx
	RtcTq/kGYp/9YB595G/LH+qNE5Z7UuoL595uBPr5EaK74KpUQXOM9OPcsIJL9zuYtax/omFNpaw
	s46M7hYMIpfV3xDv3H+KQ931/PoOSmpXPojOjW8XjpNrJjdrsvluPrueH426QhtlGniKd
X-Gm-Gg: AZFdTZekP7TWftCxsxabZfwOTUB7HrPAneRAlj1lI73jxodSLpfwJVntTRCfecdxSJI
	KsTFTeKt36n3eNaWWrd2H+Y2GQ9pSt90KBfDcA0Lp0VHSunqxCJ2l5H8+oULmwjY7Yv7tChZaF2
	b/8jLZnvwvDHfvlaViiZVVkiHVqckt4SQSCg827wyeRtzXuadrGEuwW2f/f22lApVtOpSwizuV8
	Ev2cRkKCHCjuKhoEepgOTGLP8opIiJj6bmnzMXWaofkdEItIifQo+B1jSLD4Xxsirp6z33+7Y8v
	Gx9fbMEw9C6LGl/i6FX7T/FPTI4W3kpZnHXB2l2mjA4/qqfUOgF/0P6bhVLFmJ/JrEKDos8TaCC
	VWSAuTgy1hZv1NtwnM40RYQSINHbH8oB/CQC4BDVML2EnFSh4t2d2XamK8vUVogixNw9Bu/gGra
	31o0sb1VDHdV83Oh/htsQClbI9aYHr6zsVaMSo7IH4IZSr+DniTQ/QAouSeWB7G7PM8aH7ppMF
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266738085a.1.1798397675000;
        Sun, 27 Dec 2026 10:54:35 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3266734085a.1.1798397674465;
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:03 +0200
Subject: [PATCH v3 2/5] regulator: dt-bindings: qcom,qca6390-pmu: document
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
Message-Id: <20261227-sm8350-wifi-v3-2-855d557c8922@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=kp2cEs3gvYn2l/j6FJ5knb6J6fzCy8eVhPFz/NZQNm0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7ROrB26MEHxbddAwc+9rcafCXdVkje4Lz5i
 J0sF19fEDmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe0QAKCRCLPIo+Aiko
 1cfsCACrCt1+S/5P4RMVCR8iB3PXHrc35jYeWKsR3Lxx7UynZR4k6TW8QBC+43Giq4LluXsWNMC
 Nt1VAiZaDSN6XaFYCKiVphT9ywWkfIl6/q2aeek8bzua29yFKn4dxOj3BPHBKTivkzyeeuWvjqu
 DD22xJEtDWJE1VQYS1x84p9L+RAhtCnBo37pBn58+4s3UsFiyPwVCYsffSo6xMdBKhku5Vl+1Do
 oNGlZiLZMvVQvPv/WWpbX0hK9MpuSvRAPDFog7C6IVTwBAMrSVmsPq6KR1xPmCMnou/zHX0NaRN
 RRf6CFX79EotkW8ERQEwr1iU5sfU/2QgwVudRWNkc5E0xj40
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXxiXjJoMoGYS8
 Tgey6C1ghfOvrZS25eHupODW57+uo0LlHtEdVqq3Y1S+6hBf0YKmz9gbiOo7ycDoXju3cvV/T9o
 iCuvtq18qzdYyofIvzXCdVD7AtfCYNA=
X-Proofpoint-ORIG-GUID: RN2MtOsAvTkbHURdKNaRjxGh0TjkeCWC
X-Proofpoint-GUID: RN2MtOsAvTkbHURdKNaRjxGh0TjkeCWC
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b315eec cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=_jZoHPq4qSgluh34qd0A:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX3RMBom0oT10K
 RYEU88G42GJw4sSJclpmPvMgE3gpzlovzxbiVipboU8FJWFksU4UOy3naP66boQrWec5YxjNHPu
 c8Mskz7I11b1SaPfhSqi2c7foLXyEkYoZMl7s7FeeUCdDMuJRT9sJdTZM1jCDp7cb9SuT8ChAgf
 abyjohyuyHf2HX93AGrn/FBftZ4VcaP/bz/ldz+x47d7DYB5VFavKmHGPQ9/iN9HH1LwGuoaDuL
 a4b7F8rOF4FasMK0cR0kFGaGGLsQJ/qEwRVS1zMBrHw+a3yVBIcHCgjRIkG+w4V2p5xDM8eKwds
 tkcFhworWFEEc5srX1AN6y74doWOZHk9cqZL5RmivWEWE5JhpKsghlZOQF/qkpikjjyNmC4KDsu
 /t+l7QlBTyBw/dRrnpbF9SoDL0h2BvhukvGzft6gnk8i1wfdt4/L0TchYYm/YaT46W1jMQt+o6D
 LCuP2w+F1Uz3hoOWLmw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
index 105174df7df2..3d3c6fa7ecbc 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,qca6390-pmu.yaml
@@ -21,6 +21,10 @@ properties:
           - enum:
               - qcom,wcn6755-pmu
           - const: qcom,wcn6750-pmu
+      - items:
+          - enum:
+              - qcom,wcn6851-pmu
+          - const: qcom,wcn6855-pmu
 
       - enum:
           - qcom,qca6390-pmu

-- 
2.47.3

