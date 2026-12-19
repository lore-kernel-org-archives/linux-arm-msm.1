Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678797;
	b=lrSL6FQzSu3EOAqgoCLfj0tRHW7MBc+EDCeMB9YU5pXICE8VOabdElAVDPOSj1rLzVWf
	 ynv71yuswr8DUP+RyyyhXJQWgOLMz8dbRHERZni4W0fnqshtvhUBsrzQeb1TTiVsmtLVl
	 k2S3YpCZIRHOeHDshK3sHQBpeyANM3D74Zeg0xPh4nKOFCT2PhdEevK+Yjo3FtJvG75UJ
	 8OlAZUl8DSD8lv1PIOgl5ct8JAk9Z14aCAUs9f8SYIEUIw3EVE4Ec3u2JZOhOPlLpeen6
	 kYp54OoTI22eeOvKSz19i7eeKeFeE5ZvSQeEEK27ApkQf/CCwsvjnE2UpwJzVOFkbyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=AYsCQlM0rg8O/T/Dv0EBV2/Rf16Bk5Qd3EizmRQN6aQOBfQR5wh/mwFPmLgw+j/wxZIY
	 Izhpvhv7JYyI527KuJlpxHDc2W1LI5cuRl9gOSrXtmYj8uuVM3eXCSY1PPwtUmToFA53S
	 PbFBd6Zo/BO7t2igh0uHLAtHVWR6X46MJHn1ZW6c6yhzk/D/DB1aaOz+IApUKVeEEk/UJ
	 GiF6WGm5OxJLYTscC/VBrkQlDkxzOAphSmeHtpHpq69VtHc5/6JgxRVcjAXZhwcWhN1V2
	 VPvcNmNvrks3m6dSzBArtl778qOUax2uCSu4jnF1aJBXdbNo3kl1tS9izFaFByZEhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="O/O2Sum7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FA1606A6AC
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FA1606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jP+5XXS9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/O2Sum7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u14V4062032
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=jP+5XXS9ocE09oUR
	146tL0XLyanBHUs8O9dVFq6UqPFQjMdLHTYb+zbyKPzPKCBPcpZPvpcf9W93cQ7V
	1FagA5nPlbBxuwdGRXg+FGcZKimIn+f2KAKCnX7RaKuS3ZmaRcSJTfahJbBFzJRN
	hEs07BdzqbTXkHjrcOynecIQXEuhlCtPl5enG6ksJFzPLE8nq6CPTgcohY3Jox9G
	lFTbsFqGeHbSxO7GU/hTw83OLdLct3qfATjfkYLw+NVeBRDowqWBfpEOaK0aveJe
	ZGSIeld2pkUrtCtjYISzyInfUvjtTmLF4/cSW4ERxeuZv7YHSEQlWuVvLii0JfPO
	FyAOLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540ra9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:13:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so532454285a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678795; x=1798283595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=O/O2Sum7f5Um6m38G7zYTvuYGlZ5l3NbNnzt+QyadQD0yYGZbWaa8yABO77xzBd+xa
         QEoK7zcJumD4b+E2i74CsC79Fo8B8kBlBZi62QE+slbUVdD3CqX66lqq6IcGDJlqW7ec
         Mg8G8CUYiOs0IikLSWCZZQrqQPFkQdwvYpEi1Hr/pqKkcgcWDk3BlS1pCstRSdJQ6gqb
         ykgwWSN6fcmgO1M99SK8dU+SFCHWrZhNT3NUeQMRgZy+iyqLuwUfKLtCJ96oc+aJHyhe
         NeC5M1WmEUVlX/ggqO0T8F+khOmeYmknNchsD2mAJWHDHkSQaJJQb/iEckyvbjjGGLAh
         hGow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678795; x=1798283595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=ZsRITZiyedakAoRHztY8+47gc0lkX8GmQBuukrxk4R1PwBrPWmuiAcOW8PlLx1BwfS
         8F8uAURmck9xwftd1uOaVDWxlE7yp14SD1pm4Vk/FgfmUvLtok218crJ7NYiHjMTBdG4
         EoFnZVWVomNcQardB/5IAuGMzhTwLKOcKOx1MLu07WxPkK4xvchyAc+jDCAKt8DcAr6P
         5wrA9onbwBoSVTDsAh8zWxGyUzegVoLcG9hpOIjGJ/VCZtrT1jnhcQVYWiLjGctX/PBB
         Td3lUsfHQohCrEp85HapqjgOC4hvUXh8yWuZkQ/dhGsBl8Y82+4xiMoKRW5MI0tHx8Pt
         uuDg==
X-Gm-Message-State: AB4q+uFyLHXzURcuCelkvqI/beXSyX/6qEae/8Croo0EBmStLuCansB0
	heFOgD4Ixwg83u9d/mboEaNh5J3qPXFY4k4ueX8cU5X/QdlNlmv1waIXQ6pfGJk620we364c0HA
	iLimLt1kz6aAof34iX+bSmM8vHXTUgM+jwMlg1OabCa7iwoQdrRhoJFOa1Of2+bWtdcSV
X-Gm-Gg: AZFdTZfxKLUSVFdmzeuc0FbxH2yNdBGdwTZ2GHnve2P2tNBYlqGxSr75DRA5i0p0wNk
	YSs4m9PzN/qBracLvJCWvASlWk+lNy6UjTKtLQnH9jUZv2erE+BlGZsJENXJEdeQBus4CQVNGvb
	Dx0XR6iXpSBxROORQ6yx2x5VRbaGGAXVr2RIgmh8kcorFb3ZpGD+Px9i2k2ScP0kaAzkrWV1TkW
	SuouElTZLuz/SwLGrmUfNf+dCmGKc50BwiEDigWH18wS0uo6t3odFaP28BBk6Xs7sffMkSP4Zjj
	qUyiWGqXFq9nToTzfFF7msRf3+Hjj2TiDogU3d8oAmQHKA/jvPLPYwTUyy93AjVjwQuuF7/LLJc
	BnFKnJqpkoRwvFUxPLkiS7W0uUtIL3CU93VyzBndDp78dVVuly58L97soilzHrWqsSrW1Xfl6/p
	OQbLcfZI2sc/yKr6193Fnzpe+EkMLGhxxqsJG69Fai/PYfGe9vZiYXwBn+5T/+CoxoXdMcWILT
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159714885a.50.1797678795390;
        Sat, 19 Dec 2026 03:13:15 -0800 (PST)
X-Received: by 2002:a05:620a:230a:20b0:94c:abda:7256 with SMTP id af79cd13be357-951de278c73mr159711885a.50.1797678794976;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:00 +0200
Subject: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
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
Message-Id: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma7/X94c9OUPZz3MQVLvZ+yNHECngcIKQXwl
 bizArU6tleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmuwAKCRCLPIo+Aiko
 1dc+CACmZ7nkOEFdo0/RLieGsb0l+vDTY2OabMcsQvWD2e6MyYkja/O+RRZQpZl/UptdFWZ7IxO
 ZWadK9mu9sKKutX+pnwtbO83Ug6nYGkDmyX1QXPrJaSSLREKnM1TGIeowMQWnUX8+cMZgu5jycl
 RCuiYWeE1/g1Gcv7anGh3t1hNKhKdLTJ9Qg5t3d1KmsQBa4TLtYvzWcCWFbqv9vYiiK0FFmEttZ
 8KPo48o/WbW9xPV39ptTUS8sYAkHy/4F6IUlMnCVG3EqZIEUozL0d7hyiYFH8DJdar6k00G7YLH
 mofTqsoVKMeGWJH1k6SxERGRCHTxHpkubPQpWvNIWi1w7gmH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3M8QiQ00k0bm
 9QiqtlGOeecKSE8DanO/NWvdYxmy/EKgZLHZ6cNYDImaEOgUiWAVgN0D6nvmY9IwbpC5uTfkxWq
 YLNVApszkR+2v9eQrv5LBI0LTunTGszNSb3EqqL7Oo3jf1aOkVgm6aG5+WHjRGvFZTM+CjzFaoJ
 BA2TYBH9TjjjFzoSieAfXdU+kxmbVHtRrPr4uFn4p8LssIOIMJNQH+txQXOm5S+OxDQvxjxfRlq
 mZUjhBUBmVEuH0Lb3DscDMpjyRDIlBgfTxmRpy89dipqrmGGHP3XOsnvLUa+O57V46LmvwnLUWp
 9/f070yjQZo44ai62eUl/+pUbUGQpzPOvH6z0z8109S4oNRyae+I+svGl8r6gUEt2E+27SQGmRF
 4sgPEbbSXuDCXl9TpfQlxtGHk43WwQY+UDK4CYKNrx32X0N2Dh+26PPeZ87BLsC8NI6f1Mbcmqa
 HaM2NoPq+XpY1/TTEkA==
X-Proofpoint-ORIG-GUID: HU6WHkY0-x70MA1nYuFqKmPTnm2YCftP
X-Proofpoint-GUID: HU6WHkY0-x70MA1nYuFqKmPTnm2YCftP
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b2666cc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX4a93YIrQV2F4
 5un3asYpLS+7AG0m3WT2Fq0qHUi3At239YrOi4ZOVH7Ys4VomOqhgYgz91padUL0agzBR13HHHl
 zfjcD7ddRn+WKv5lFvXyMofqDNv81XA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

