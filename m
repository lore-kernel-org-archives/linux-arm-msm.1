Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539334;
	b=4Lx7z3+ArfE+WA0/UGbhNuzEMTddcDVwm29SMp9meI/GwaQMlsmanN1lFjk8wLrbSNGi
	 MOk5sVglEnU5MCTggO2IS4aHJJv0Znpv6AWqiehMUNIHst0yYygvUS6tEoWX04dsbowBP
	 BazeqyuIWh/ycNKZ+n+eQOr0QqGS0N8sOHRNrEiW5NnuKHNoGbNh/K/ugm3MT/cfUPQUW
	 PH4Ch1jOaaqxVXrYkMXLz5435bZK58lXWEI7eGAXqXoqhq90G2KP6n5gTmLdngd4+Fsyj
	 8nXlbGwIcgmoSaHRnrRSS7IP9ln8n2TxFZSdWcKLtQ3/IzwhFgogWM/vWvDQe7J73uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
	b=ee+loOQoM8p2mbDnNuPvU4edGhN+0UB7M43C2v+8hxzFUJCSTosZ9kK1EWUkUBnEXTcJ
	 mTVkBpPLcrKqPYNn2XWC7wpscFQmqjhWOO4NV5OVyOtCxGMtJrngiIHVkl58l2ezOqXgC
	 Dxdx79NXHdxT2VeXWdBKMsN79HleZUweEqAGkxUGphK6/mfSgu9+iD/1WbrobD5zmOK7W
	 BL1kwnivDrfHf6hB2JbX+bXeSRKySd+CZi9iNN06v6HtzHsIBhHp7240cbtv3sQsunLsh
	 XUQV/OdOQBSIDJ3EU5AJDy1fSGBzmbx0P8j7zkYtbIPepj8nQ3IFf+FeRklpDI7NL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L14M+zY9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zvdztr7m;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6652B606A330
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6652B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L14M+zY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zvdztr7m
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kuET1025539
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=; b=L14M+zY9MJWH7TKT
	o0q9PSUE1SL8+lKBXv2wFTb4tD8V1QAECI9LC9oeSOnfSb1vAX2NtI7xWPclSOYs
	uFh43KFvBPdiPMYA89rddCqx0DNonyrJemBQWPjpidq21fg4Qvy3KAt/ZMmU0dZc
	4s7GDWrE9PKfjLUKtCnwGzPBfLXqfdX4JY6e/qIUTgi9khTPrmahj7DplVOqiRME
	XIAWEDZ/fAv+tCcviZr7yA6Fx3AdlNzZzOR68SUog76uD8SezTA9oleBqLgd4OEL
	1NjstlKystL6HgIFdRjdBtMlvIZddvOBNxXY3Z7KuSRYGh0bxQneBs2Onpmk0Mf/
	o03Ysw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstt809-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso84890135ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 02:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539332; x=1799144132; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
        b=Zvdztr7mynm5IdzfkWCUWPXKTlBIRWMo+VtkrxiwQ8CJhF5kXVNHBZsTWiZh3PvpBB
         MAcFU9O0Z39xJKNoEfBCDBVK/+trdiBAVF4UJSmyMOgwBjcH6JVSTWuvd24qQy4v4HCO
         KK5dGxkNnxJSYL7/pxBmVdrqaKRR57CUXjTOpYgqkLl4L7IaSUUnFVONHl0lW2xj585e
         KDWMN7wgYzXnbjfZwV3nJquq/PwU6oBcCek4U/x5V6GtFfnZCm+iOyo93ogNYwFRh+TR
         E4+Ie1ai0kApswFcpAOaq1QbmeirbhGgH+BrNKWG3eGnG6tL17zD75lUH50I5DLBZtPO
         auEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539332; x=1799144132;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jVQX5BOrgzpZTstBRAf0XX3G6Ilia3TJvZ28/qKtpJ4=;
        b=hDS/b3CJK+6czkTi4q5DR3NFYnnDlKXbcBDW8dB0vBDyfQURaOzgeXOTOjcvZ//D0B
         CXAoXnFrrPPlCB6YrNRsFT6N2TWYeDgovDbtLYjTeS6rUMI2U0mpHU5u5PikfDddMUX/
         3FEMPf854CfUYEktFlc6icyis+Xa9HTm9Mf6szBKJdhfko1ec4HBa9oqtthiqO1irV7W
         Z70w57E4z+jMesVRl9F74ToeusR4wd7iqafcvPyU5iXjHap3MwWurttVLJ8lH2D1BKMv
         Enthh1H+wxWKVUWPiIKB6Ed9WerCgcCVQJ8Cy20S037qQ0sCb2K36BcSLBEDuE/7Jm21
         O1lA==
X-Gm-Message-State: AB4q+uEvJXV3fiT990pHldfckGW6mi+HewKis7LM3i+rfQftSLC37dQA
	/gshY9RWP/589q7GdtT7qpx7t8suOB6mu0omfmW5NoghrkCjOuvcq+/N8aqKjQRcoaqgkKlH+J+
	r2F7NZ8Ag0r/Zw3rj2IuSJmsJ9wlx6C24TiXyBisHfHZ5qvRHPMXeX6nQLD7+eNSpuTw=
X-Gm-Gg: AZFdTZdPgcZUXqO3fb6IMnwPvpCN0FHWAt7TqsEao57EE8EJb+NCuUQgPssc6C9h8jl
	MOYhlaFg203Qdh2tF3klwVPCCXJQlcjo1C+OHAAVHVHEEnSvYgCnpeBHPXQwp+v2c/SwHulBhW8
	WTza0y0AklDVqqwDnlrsm2jWrrhUQXcPgCRiRxc4edEM7L26z1MEpAxIlBuR3JMx2cc129cmolw
	Izg1g+VqRmU44+Q6K8bb7np+BHmh4Dhcwfw0dh+9kGKSVR3hjjjgdBUBikWY0c7BF5/YEXusllw
	C3gxKE+S9sTPOqJ+rXIVu0d/i0rjfN2f6hnvPvhMirg4N9i5TGjhBNCEneTg31rE0i29Cw43Khh
	GsYCRI1HSDu9qzudcwPK7Mt6qvHnfPICRp+yQifsH21NSLZGECij3S2jPCXMTpTx1P5bQRYppIc
	CkthRO5o/CFhzdVw==
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr216576395ad.45.1798539332355;
        Tue, 29 Dec 2026 02:15:32 -0800 (PST)
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr216576095ad.45.1798539331890;
        Tue, 29 Dec 2026 02:15:31 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:31 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:45:20 +0530
Subject: [PATCH v2 1/2] dt-bindings: usb: qcom,pmic-typec: document
 wakeup-source property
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
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-1-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=1035;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=H2jIMH1TCrBGtwB7CmFbeYnfm9Sh2qq3ByJJqb4n2jw=;
 b=gFbKV/747i+sIMmmzw00ANZiWfOt+ucPdTzClwFLmSm9OFK+w/ipfUgEsp6eUMcVscfpwGbWG
 fLW7r5PtLdaDDA7WqnbhIjvz/J8RqOjhukxenjdeHNHM882zmYLc3cL
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX7f3dTJmwKKQB
 Z6HIPpHCuopw+XXwA9FRzeya/jGT2xIRS2CgvtgFIhIgOF6fPEd90MRgkrgTG1strEEB0AoxVdE
 RX1qRwZgK6iU885gFA4iqzJjq4ckB/I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfXxLAfRMkZ+0y/
 xVbByu2u8De3BQ7aRbcS8/9awpA36z8SZHB7/GPSiiIJxeLZ/Uj6c/6EFXnfluYqp2GvuVeT5/g
 URsjsddV9H/FVbt5lp9CWUBQSi1VkX+WZVop5oC7Qsks7/qFMkOkx4I2QOhHRkzO6rvQIWlgrMU
 TfDyY+ytPbaH6+XO1OdIlvKUtwm/wdKQQleFwFXx4HW4/StK3GDImfaYYEsWGsLLqVSaWY5XgRO
 Y2fi7BrOst59clGJOOfZdpW3SePCrcc2cfrjJPQf4kiNkA55iIAbyt7OY/9gmt+VX5FYgarDzro
 73GAWTKzLAC03wvKtdWDi2hucl642CCsN7rVtZVC/JG9b3ZdihdahajlWl0LinpiprBrTMF79qQ
 pM4uZtAssbpJVK84tg4W0JmhC5hBkwxiyM2K8KBtUnWnCq+A1eiUnSM3zcAgBtOM+gD5krAETeT
 cZGpz57/M2EHsPpLo+Q==
X-Proofpoint-ORIG-GUID: 4aniXITBYj_3YG2T8L-MjDwoPhKx8KR5
X-Proofpoint-GUID: 4aniXITBYj_3YG2T8L-MjDwoPhKx8KR5
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b338845 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ruQUYFbh4qxG2HThlo0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290040

Add the wakeup-source boolean property so the Type-C port can be
marked as a wakeup source, allowing VBUS and cable attach/detach
events to wake the system from suspend.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
index 84ab93e70d99..1b16e32555f9 100644
--- a/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,pmic-typec.yaml
@@ -86,6 +86,11 @@ properties:
   vdd-pdphy-supply:
     description: VDD regulator supply to the PDPHY.
 
+  wakeup-source:
+    description:
+      Type-C port can wake-up the system from suspend on VBUS or cable
+      attach/detach events.
+
 required:
   - compatible
   - reg

-- 
2.34.1

