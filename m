Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294217;
	b=goUutgh/L0DSr02DdgwAs60zhqLxgZIbHqNv07u0QgqVIGPD43zHSPF2+8cRugNNY7FG
	 mATfI5JvYrOnJHNoM0I3eoaewutWRgcg3ywzmDoRJTMrqry1R18UjxnFYN6P23tJR6Jm0
	 kooA/5tGvcCfuqhBFOYWiXY8RVtSFZCD5/5zt3YancsdAnIWzLQIaZ568bQEf0EbGIUK0
	 phmYYgw5lPhaBaK6+jAGYallkk9hGmlRIta7698NfxLzIFRRuKLG0x5NhchBxhaGiZm7P
	 +56S6NfXKkdMaN+7rn9ESpn2hwGLEJ/iXwBvkbHbVRLm+PyBzPwI0wwdM7blB3H4btA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
	b=CIyTwNinUraI2OPoyO8aQ4lQ0uIQXITC7WaOLqLCEWc2wbeaLbBUDbO0fM0jWmAU3VYr
	 U5729evRx5Bng6uceDJaKM+aH7OrIxt5/v82vWdoF7cdpRvZWlKxVCZq+Kb+015ta8H90
	 IEOUo0X+t44j/oc177FnYAGMi2yMwQxvSOFZQtkNv5KtBBhlqhka1cWL2iWyT+BioDzIt
	 p95nDF2Qt5OyHZDpIe3COLcF18SF4vcLHE8dcEUTFsWvSi6qxvrM00tg4hJUGKgd6hXag
	 MxZLJn5vkRX2WtcQbrqpOpvxf96fFXT3HwD0TkMUf9s2NXZHLAl2xhzs5D+6hRtOejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrqx6PfB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC18606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC18606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrqx6PfB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFwLd3964933
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=; b=QdxrF85sXxP/ANeE
	rKMCx+62k3+O+jwhrv3wD3YmGIwm229FctXwykqqvHYY2sx6oYQzW+v2tmMf+zAM
	UkwHo5GOsX0wPrx2+gDa6w6J6flVx4GdYe8xLa8mTV32Fp3x5gPBtLfpGlNN6Jlu
	2qzYOTpdJsSkSZDEzd81Vy4P2pszRQtxtDqK03DLJNygWVqII7/h/FAArC0SGDD+
	jzHM4TQBph6HZsMaFeHJL8pzlmeQQBAfHafYP9pKaRZMP7fX26QAxgudGWoVNb7C
	HdmZbJTX47jjYZcGafvp+WegUR1Ss+wFXNAbvXBYUXMXVs/ewKLef9pvs+IfyIWM
	S+ONrA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1g9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:36:56 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso5144393a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294216; x=1796899016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=Lrqx6PfBhXYcOlahEgosxyA6LiA//vZTFKNwY2wwzVcrfqitLTYDh2bK4Av09XQkps
         PUH+peAVSjV0P/5arFOvIDIoOiExORmAQNKAkctc837JAu3UpMxRJxtplDY9LPYSxYAd
         56TL6lSb6jwThwy1KWiYHB44gnTRwpNKd1UwHucDPqw2BJVSigyUO9uaD2MQpr9XgX8A
         DhhJ1qS0PB7xDyLVjNJ7tTr7OJ3M1F/ctL3J5djSB+8HE+Tx9n7lP7dRXh4GxB4jylQZ
         ygwbL6Kn7rE/kACCB/x5ij1SFi9sSMdt2paI+8dYL5BFGyyAPIfueDeXIgXVoFxSn28G
         mPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294216; x=1796899016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=Iqo+NfFluQ30MxzoG+1vFdYSfyPLu0uLr70MnBy/IrU+I0p/aGjl0Rf1roQ1jsEd0n
         dSOfQW+BlwygmyQq0JjgkYDDUoLPVX6h/c3MTaMecN6xJoerxkoCk0fKflXgq4JJSjCk
         ryLh7t1GGxOE2/jN6+IXLqSaGjBpaYm3DODKOmoGyQce2VuuEAfi0/ky38gebaLwaoHr
         NUMMVapX23DgnukX7B4prLexaApYeS6aThC6JUVJl1kPetZfrcI0i7AKQ97iaZ4C57V9
         oQi8kGbf71ITPHy9+h4RZwrHQK1vlzxCMW+mWnckMDqWYFLe+veG9VPzi5Py85rgdLIk
         weng==
X-Forwarded-Encrypted: i=1; AL+hErHWB2hOOGFs4dfHjTbKi8HsVjSgHI+7hIbgp90YxmXIFxJE6Wy0/dXk8GHMDXxH1PcwONZ78LUQaGG9k+M7@vger.kernel.org
X-Gm-Message-State: APuU4Z96A8Xwkp+L+pjeg9FHDyCbRl58gx+8XwyTwUUnKIenwCOkE7PW
	R8xFFglAaLeJVRdhCtU2+vu0v6rqJTYHC9J3nPaDcTcLj6uSyzDTLfBrRnmvLO3ZIPCWSK/tX1w
	ORhiCQscYEeUPkDASPgGBFYHoj1y4SZ35aAIQRJU28m11MdA8Asr42Wg7ugUN4rLbIg9S
X-Gm-Gg: AZFdTZfkMR59VsS65Jgl/iu7q8aMMKFtJ2DdTn0P1bwRV0+Z7/B83bEr6khUyXBHj3p
	MjLU2NW0gSttcHwwj6mFsVZ+H0ZX9uis6GoI0epkTtiQfu/rEj1pwM1j/PLI32ns9D/kUbzkc10
	92Q7gJt9lgwygAGV8mzLYqaZXB2j5wFSy3ySaoLNPJYQZdA+O+Fa5YowMXLMn16o92qfvn7BR2F
	AXqfYZU+nIRssBoUBEJZ2X5j4ez/D3rwAZ8DZpzA6ka0WycXRyeeRSnO1RGYGlPcRU//oadpK8m
	hgYgJbDmW/KbggxQ83qGKpmElV3QBYS2XgubehJD1zRPlwCUQCwfOjJWC+jWSuAONnOKssjb8JC
	H5l6ZOYdLmOFOepI7DJJVO49o+uSsdYs49yKK9r2oc7uhBmdovOH/djClTU3vCb0/LgtnzX7daT
	P6
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458330637.35.1796294216117;
        Thu, 03 Dec 2026 02:36:56 -0800 (PST)
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458300637.35.1796294215619;
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:12 +0530
Subject: [PATCH v4 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=896;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=qoLsula9OU7Li8/jIy5V+B+v5ScALXuGDHJ4z/HtcXc=;
 b=pM53Sl4/EnUPqHG5GnurTqah0qz1RJPhPAvoYQqdZhBWhwyacNbSa2Zf12wpWMbeXIN9qQAWk
 hl8Ju9z4j/YAPnSlBDqcx3uEUc85cdiWWeeorfj1BaxTff8jsYCnIPl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b114648 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX8Cxg6oI+awyg
 X/EOS4BP5pSzNXrprEEZEYNbn48uE1OExKFOevccAj8NR99pdkTPdt9K1N1JQs6naCTXw/taqap
 G392YJC/t6A6pJ6guA9aDSSnIkpln+h3tHy16wwaY89L7GnrIHwIzrYUk2NFh6mYTdMwYcrF/Fs
 RcfTKgtxGiVr4O9bXQzQsnxRbzXqO1yeJKLnjO+yvEpS8hRfPirSGdqe6qTdD9xbTOB+PXquOrJ
 Omybg5NTWuiWXPHci6l8+8Ie0Xx055XGg9Cbq0Y6nn+amKAF7z7v5fyVopKB/b6qPFh5VI/mAnB
 RahrdiGm0ig7UlylHkVP9vpT1fsnLZ1xMn+E/sRE/4V5HKYj+zkJwOEPru9tzPQiIHxg8gUbmwQ
 VczHegSzcXmHSB/TEzLzAwO/utfjMmDbKzRUFWhw8kAp8eFPRy7xU5WtamE1JiuSq5V63Q93P7f
 juYM6FOlsfsVN4D+img==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXxqONV1f7sZqy
 iK3Jljvk+em4hzcwG8mwzdq5Wi9HiJ8cACwT9Ac6O1Fh4JnIsZCvjyjK4XspVW/8Cx8P2RHw5wg
 G32YBRivZzDSTjSABQWdd6kd93SIKRE=
X-Proofpoint-ORIG-GUID: tVz950rb6jyFQeDaLQs_qW7VrMzUnz0l
X-Proofpoint-GUID: tVz950rb6jyFQeDaLQs_qW7VrMzUnz0l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

