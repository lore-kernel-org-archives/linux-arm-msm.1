Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574192;
	b=cRlnD63Pe9SImtJkvj6aXc7LaZpBcuD29ZP+Be7TMRrOSATpbq/zt1hRa7JxesHr5E3O
	 GnXSfzuB8oD9M887PRaaqfNwlk5RdGe6uvRD85qT4k5kJjzEnbGxWUjUlgD9615DD08pD
	 xqmg2AiGhuzIwk2yf6dWrN92JtnX8Chg/t1hfE3hv2A+Knr4UpaiBJndaUdO0iezw778e
	 mHOE9F2IP3XkQarv4RqKDTOaMAEnP6fQY+zVKzqjmuMwCUmL7U2E2o9dgWOlIForGV+t7
	 +M3Lvz9UY2ek7dL5HdM5HWUBDg8e26KwE2cPQ2U0uRQjmCape8Cw99LqParwRX+lEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
	b=KkpMKG9oUrsS2SRxPVeQdIlBM3kUMPUYkw4sHzZSHlqnECQHBzAeNSEh4ak9tF5wrasf
	 GsxueRZnjqjlR8k9qhHRlUYPzDQA/YzSwS14ZDYupMoA+zfkLAumt8JRq4de7C8hiWeHG
	 JjfhBbSBQJaPVUT6OvdUY2tbMKBdt0AxUXVBmjexhhdIOlQ4VulDjJadKQbGboXt+L/eY
	 uP/WXbEOy9YB3tyFbMRwp+ERYxqm8mNq6TKyegV/XbioxNCb9Ost1bYMOkgPgKre33mJI
	 N7QowSHejMs+44MrN76UeGk91oKdRcGnl2/1XhTjqDB/7i+kMZ0CzNGnpYayVauMkCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DM1SqYpc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWIiP91R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34C4606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DM1SqYpc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWIiP91R
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8Zs3608867
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=DM1SqYpcWUBVXwDD
	hHBm/vLegkjFlbmHysgbaH4QrLSfGwwyhW27GkkjKLigjha2yYOhH+aViJQHja04
	bruXSC1Hz07I1HnsIO7EiG/evNgHtl5qgAqUdFGbCe/IqL8KiFJTeZ4IZPmDPhzH
	CB48Ef/9YPMfRVzN0mUkmGgI5BNAMqzGXDqqaZJt9bmLeBMJd6zZS0NSyq3sk+Be
	BLl0j3d2QVc7BxYfrQmzuQsSGgfWEi7NEjg39o/aWpr1lB1aA0JaYrjvF26ow7NQ
	0+uj1U/9nWB2+6aCvZgnidv/ijvTB1N0wBYNTDHvrtN0UzgEfc94JKkYNRRIdth8
	b8KHXg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8erw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so341600985a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574190; x=1798178990; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=WWIiP91RAXwXszHx5COW88hKdftKzk6ha5lEtcBklEpeUnxJWOOWa+Vt77+Ly01jr7
         T7d80PGYGvVdH2ce3ZwB29jujcHBQFLL+emsU2qfKlZ7j2dggYHTjzqBCpekB0ut5R1T
         Onu+d7CrRqrqa7vUMgzoQslZznU5SN5x6sBIdFZZsjpV7jILF7gt3adnPeABojWBH0Bj
         tKkanf2zGxRDBQ9eq0RTtydfMZ/wexH1z1c8EhEvw0O59GgYwFIDChTNNiHpy/kE4M07
         NQJC9UmNYZIR7KdTHSksM5cE/i6T+dAEmHrcb/PjlhL5RR1sugQ74z0yxag3x9qCgRMT
         rIkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574190; x=1798178990;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=We7Ahqotdem9+0sL/aSe/execwVxZT44TnHZ+pah5B011Y27++nhOpDBZNXfdgEaDO
         MI1+4YmLCADVrpJYOSCLXPtMRBgAx76AxX0u2GhtRHFACe5JR2nOU0qP+4qGq+Cv29Uj
         eRrNdKx/L5S3sanCgNUVku4uwBNnXWU+nJ6XVLc2CcIBdrPzVEgmaasfQmxP2NHZTiLN
         PSvzRC6gY0QopKi59iMKYp+u8vmGqG+4czausHab+wgw43XfCI8G9KFds/cbM4OLMGzJ
         C5DNYmVTN//9HieK9T6gH2SbQOnx7ML5U7lf/n6Gw6mlOwuc3akSl/JuhCymmRDTZjMn
         bnyg==
X-Gm-Message-State: AB4q+uHOwfuBVDYhtE+XyOE7d4iWM2rMa4pfar8JEJO/b6dT2CfX1rUr
	1G7sVK9EXe/U/IfeE+QUYdaxiFTHvcUsTBP9Pc/TEliVuNegGhnXj3nDkSvPwVPM3fXWiZISO4t
	zStQhnCJ9FBUuRJN/7bvp2D5waF5I5OJ1/D9G5ikkvv274jQa+H2w7p9YIyXJ9maiCee0
X-Gm-Gg: AZFdTZd9cXvsTVdaQRc5MDgSpoc/BxJ/VfMonosQqYi4YADTqzpvI23U08oiMVVDYJw
	eQ70EaDxexJ5aI3pvn06ufstX3+6N/LMoAMBZx18NtKZxIPIkJznyc58fQSgGiMB7DgJHcrmp/h
	IVMeH8Cjs8J7kV32/15drUt74zJDFwdYM/DXtRuC3x9bs2qE8e1hAlPAKFWIkm1qqPX31WiYBCG
	UTwXKJoKdXIvXvfc73FoR7MxOQW4HFp7mE3zfavfwUKnbYqPDaXtqkk7b1tbvwIw2BYufiaWsSB
	AegxmLjnbVDAG4iTXc+mLWVPquc9e72Nzvp9UhuXl9rLGkVnRxVwSsdG8HyHrmH1revrCHYVmWb
	Bdk3jznRDIkdlat1XnBOMpW7mB0VCIo4mJzb0+tGd4anpjo93do//mVSF3Rr4Pv9tWByhA0FaaR
	m0HEUfcbcPS5jKzWstUu5Be8UIdiKOGZLfujpZmq/QHzoCnUHJy9ceUd9AYGSzxTs8RaQzb00w
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr608981985a.51.1797574190040;
        Thu, 17 Dec 2026 22:09:50 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr608978485a.51.1797574189474;
        Thu, 17 Dec 2026 22:09:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:24 +0200
Subject: [PATCH v4 03/17] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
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
Message-Id: <20261218-msm8974-usb3-v4-3-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4cGQ53jFWDI+50zvxHOw9UVZw7Xf0PP6YMe
 MLqpXtYtCGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHAAKCRCLPIo+Aiko
 1byWB/4i6cd5l2yW/Nxhgspmpj2LgpfUU9D8je2oS2VpReb+7KTU2hGHJ8tuDz1COtDHyOP2Pfp
 5U7Hwdd++ZQ4juYYnh8Mo+VxIs/R9oBWMHKjofGBQxrFlPKqIJ50P0G1H8myPz0ref+K9rUbotL
 bUrlYvbJb4dVVQHjXG+zcemkV0mZfdGbNt9PmDTfIk3pCAleRlWnBrTRymrOK4W0+BFJH4Y+V6A
 3tkBJ6FAV1BOl4Or8ZWOR4uqBOC3Yt2TIJu3+v/Cg8mY5zBmDbbSXfHyDlUyt9c+Bs3GqC2QW+s
 9C8zMkSsgCVUMquqGyG2Bl/YbUrpzMzgLRv1M3ZfTTGlpwuM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX3RaIzl2Ky2Nh
 wXgmQLU3JtdgFMbOSaS8XRV3X8aYBNoUcaSRM28luEMjknLYecPrFCTfHBI9e2zxcFK7O76gWpn
 Sb8cNte/9+TcN4/rMQv38k1yuklKqQs=
X-Proofpoint-GUID: y35zafbXn_P8yAlAI53fR4kPe4MkNw4f
X-Proofpoint-ORIG-GUID: y35zafbXn_P8yAlAI53fR4kPe4MkNw4f
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce2f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX/WFM3BLwCUca
 q91TjQMzcgE/9rRDOPl9T0OCBMGy5eAP0uI99VqQYI91mL5kqwDXJwIW+FTCFC5Z/aN6G+Gh26E
 4vSnurec5WKU9Ct8bWZeoFksgmYZaF6V6F/SqAjDeb8/oC94ZpmENQyew76+DV4gpL+fvZaLY91
 uvsn+4NzK/74uHx2NFQKDGqO+OyZqAArurnd95E4zG9GUSIWHUyX6GU9ehkLY+RdLGsYsWoubZM
 LRBQdTAHQSa9u8BTdFaekiNcP6irzd4OC2t3jtd0b+16bd/OYh3T5lI+2oF1AIVgOBZn2nWDAT2
 8RdhtjwCNcon6n3OLQONbp8/jfa0XVbRfjgaFCurFsmBwJXe1xNerff1tpGHYPWFgHZdqJQHKtL
 rvjgdUZo7t9EGrcE7WDN+q20C92lpV0L3gnIsGDXNPctG6nyvjI8yZvhS7acj8kV6vO/KZdC59t
 jI6WZwJivvd+EXkW4LQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3

