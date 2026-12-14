Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263066;
	b=da4CWASmdEdUOZqKe58zCgFGEplunEV30fkWUOz0eQDIQGvpTqbTJ6p90mHdUZpSAnb1
	 3U1Umr46qSQkEd+g3PccoCSncQvpsRvTBoq7aAWJlHzOO4gdMF3yTb46TLBjO00EgJ8eM
	 zQVazWxAhRhJmxKS9YO1LA0UhUEK8cD9imQ/NHFiaVDYbTgtr/ChZC574Y2H6TqMUgg4X
	 WilMX5DFwC7NU1sjO5L0GsmALHsscAtJICBUjjA6tlDOkq35FXVi8i2kDzk1Xp3uoTO5v
	 il8eJEMTK9mZrvTjHjerSl+TsHvPKimf5RpPA6srE0w31iv0IduG8dliW0Y1EeGGPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
	b=nlZabiQIPZ7l6XDQn+L+naxFDifHo7Z8PsUIaz1eisGw7pQncwpg80wFA+V+rpDsei0l
	 8V0BbgwGY+1oZSUsfzeD0QeHkxIR+g99dOThXmiltjTS9ObDqclykO45/LPFBRSxW8/ts
	 QpP4i/BuKmtkjuXfcDUsoICAT27upAysWXIcP1s6nqC96NYZfOMLOVai1aY2a/rznTfmc
	 /ceNbYNaXXOq09U0zDZHOEmdqCKLG9gpgKHcTzfY4PbH5VCIHgb1elUtC1wz6ckndoxfu
	 Is+mhzpKLjVLYGVS2f8LxBy8cmC1yi9kQyJs/Jedq/yFn2R20SRTLbgzVWqlQ4I6mOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J3Qs22Cx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ttm2UIJ7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEF1606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFEF1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J3Qs22Cx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ttm2UIJ7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkBnF3637807
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=; b=J3Qs22CxI6iv7PaJ
	WxE41cUjs59/aB411TDMmv3xQpA91yWUVJ314MVJ7EjnTaZiRddEyPsZDig852ZT
	vnf33mtsXRLz2PYnJ2aTafq/K7Mtz2uyfz3DOHDdd/8VM84IpL1mOXvy6tsdGlCI
	WYVi0fK1nPHCEFuBRu9x6K02Lkfv2FkjTcv3e1MYML1o0dFUO7GpUby/FsUzbRYa
	y2lC5ztVUiwi/2H/4rA5ev4yYXLHgdiLofOaX1VP1JX3XsOCJt6cAmCEMPYD+8c8
	E/puQcAb0wceuMwzeSwbnaL0IIwsW65FubkQPzl2pbUgcuAepuj0G7fKFoFr2AES
	ex8Zow==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99k01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:25 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso2449801cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263064; x=1797867864; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
        b=Ttm2UIJ7uvVw2UdhWKCHS3hlrieb3wP0AhGnsVCn3mZD+LOm793C+/IVtku7wkPVLv
         pAqYH9y5yyvuxYSkwFg+TqvdsNOqSLMjoGCIo0AuNXoA4H1jyVTXuo9ypbt4VskmBhVj
         M/OhplaX/gOxGudutjJlgSas5B/Pc8Q9PtnRt4RfDX8W2zJBYZsT4nkq1nf4SRjgLUZ6
         W5o3V6+4T/GbEXbzRYS3PnN9YBHBY8HcKMB5TKLWLQ40mRMpYqusslpJ5Lt7u/FV40td
         JqyD7q/L4vYU478XUGdLmGnnzX4ZWLGcHL/6OBMnp0K6AZEg4Mjt4h3MQg2yuHfkF1tK
         VuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263064; x=1797867864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
        b=sO8P1fQ8Vr8RJ2negfO4xkHqUjYz65R3ldYARJAH/HasBOFLY6nrzpEuGmgbUE/MDq
         UX9MZNE1GiLKIAGC2ZsKZzonWrSBliMZ3McsS11+Dl9GMvk1gLlVa/jZVXhetMTCa165
         4gPiWpjSo58vhABcBWyYZSIad2hPDXK6o3JU/1iWeoWtZUU96mNz+ZExCxaUbYxZwhuH
         zXiORA+Q5Nk5V9sxBvVtbC4wcsU5s5JgVDKqI9Md78mflVm4w+gahEh3njZWUH13g+hr
         iMtbQXQrR9ec7ANZ8trYwDGpcrsXQvvYdb9Fp+7WpB9LIWiM7CNqNs4buR9giZA+EW7D
         vPog==
X-Gm-Message-State: APuU4Z9Tp/RMy8NNj8ck/7YWUbu2YTgpbbYZjRgF/dSJcAFqStGlS4uM
	QSaT2PDtGnD49P0kuJVh4bJjgKkhj7VQwI/fFPmQg99zitIRiLyqLUCcYe0VbBCRzgMlAIFebWh
	jpb1LiloN9dW9wALVl5gT4RuLABzsbh12MYt9Qxs9SLDLjteCyTN0kzfQqWo7XW9hBgzO
X-Gm-Gg: AZFdTZcbWiIDXNQD1jdgnqNNc6iHshH1EjKXMjrz02hoZ8FXwk9WlQdva6RAezdZXr6
	JtjgjbFrrVeH1TJ2g9ke4+JMvkgfgWYTWv48z555PbqpqANcEKFBMIHaZllygEJH2Y+HEKsjN1E
	5AE3lV9pDj29O6NI0fuRE2tma1iJWF6OgBHToK62ObdmaxOuzYPALh+piq2Aezx38yDpFkiIjJh
	A8IIG21/dfDvUh+ZMCUzS+4Tz7r3Ee44G5H+v61V3kyFMZMyqlms1Xi79qf8n1jWOGB24Mz2acB
	Hk4+YZU2adEiIz/y/jNDMgKNGa++Fk0JuL8T9FcJgkLKiNdEBB/adUW08uhrpOGdctx+CpjNv6r
	1G4AIIMqBm6YUJqgz39+XqoTD/eKbt4aJn2ImozAH6UPB3sSh7SeBNVYkg+ybvTUF1ptDWl258w
	Ti+iDSZMlfzq7rekhvyKjl27VeLtXJ8aAKxhrD4APpUC7fac/TUwAnRLgBU45uJRvvWqkPjdVc6
	w==
X-Received: by 2002:a05:622a:345:b0:55e:b0c7:532 with SMTP id d75a77b69052e-5602c18d740mr6940701cf.22.1797263064169;
        Mon, 14 Dec 2026 07:44:24 -0800 (PST)
X-Received: by 2002:a05:622a:345:b0:55e:b0c7:532 with SMTP id d75a77b69052e-5602c18d740mr6940231cf.22.1797263063620;
        Mon, 14 Dec 2026 07:44:23 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:15 +0100
Subject: [PATCH 2/2] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy:
 document the Seca QMP PHY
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
Message-Id: <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=7raBBpm38YLYgHRdGkblrJAft6EXx33+sGLEpQrycNc=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QnM67MBT2/Blb2HyFTgMKvXeeUuf7ve2UA
 juoJoxdKYOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w079D/wKLi9FbErmu4qeRQikeOHyKgYRmleyRyaiDSxR5XZjf8Jg+UBes60JxyTycuXPnmGfh/9
 PayS5vbaDiQe5MpcK2FzizVNsfbPkUDBzjPQzGHu5pmLOeWWUqd1TRrx36+86pjJP+YI7VrUABM
 GKukHM4hkZhRiTrrsbkE49qIokX9Ap1WZxOZZPjPmY9zFOiy6I9c3XNfWrFdhBkhMbLISv6qnlb
 Wd9ArK8pkJje6bt9NnFIWaXQRe+aBPudeDr96/ewAwq7AFAsALK2ZewIKCQvTwntPVOcfKkpJeU
 OedlsHXfSASZ5j/KggxEV4H5avIwXWcoXF/oJPHcB4IQgCRANuMC1RR78d8saHq6r4aAtehbgmO
 5husJmp4HU1LdMYrK1BNqmUhOhaEcfv4rWqEdTBdYnCMpg4cEJnE8Ahv5k5e25reUTZetmtqXjY
 ZvPgEubEGNkIPq8gHMfVHYWJaodHXBxlemplDBVlAMtKPeyxcqEKDgdn6x1KbFSLk6QrIDxYS/h
 EE4o1NfZMQ7RAKzSiHhh8bCq3SqAa8gElp4qg8luSrtMUOEWqciMkbs0cplKxEEdFEDJhsc1OmN
 fH3n4sdIVE7w05XH4FhF9vuFIVQGH4k/c4oTgclrNA6g51Y5uT/gK2hYqUdcuvneOHc3UU8O8ei
 0qt5vyU8iILVYsw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b200ed9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Ja3b-lu9E4wbHkVJU7kA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: iR6scTpK5miLtb8sk9C2hXPl6JnorYz3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX0p1eKAXOlOfL
 20o5j0d3S3okGLxmblaEdDj8/LuVAcxKJYw+iBocXCZ7NXPpzMMmDpfkQgdeR/mvJGaoZibNDzf
 6aMvuL2V3d3+wuDiQZ0basUKrvSc6KNCHPKI6oejaken9pyZXn5MZ2GzTZLX6OONrdpaB/Uzabu
 3kyDZaCY/sXP+eXwoKgS+sVVLDQXsbY/yal05T407CzYZx9jNsT31Vz23X4/oXNpbJ9vJnUJmu2
 DxF+78p7zyl5Ks7zgxJWXY7i2hf0k+z8/DdlmyuyJK1HZ7rQ0PWodozPUKpMlZty7/b1RRQI+Fy
 KhrYeL1hXlbi/uyefPApm+Sf5jo47H3FDhv1Z+s6MFXduFiOZMILxQZ194Xlrt+4cPXITB/fPJK
 jcf9kpSmTB9Pwm5qtNHzhKHy+HEk/oeJLA2OzhDV3wNPDmCKMHOyWbLPjBY3B7+16YcvqzuJJRk
 1W2/0JL5CokyprIqJ+g==
X-Proofpoint-ORIG-GUID: iR6scTpK5miLtb8sk9C2hXPl6JnorYz3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXx8edQaStX1R9
 5zd65yEQMDKeYOGh8w+71h/me05CqBo5gxrG5Q4zeLlIR7WMwCqBGSONU6bunZ5rxO3lb7IeS0u
 Ed/fI2wcoZMGOXBra64sfdA8xbrlkBc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

The USB3/DP combo PHY on Seca is compatible with the one on Nord.
Document it with the Nord compatible as fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
index 13e64fe510b8f4218bc11e1c92e87ab3b02d5ba8..be7311420153de90b7b884b13902084325cd48c8 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,kaanapali-qmp-usb3-dp-phy
           - const: qcom,sm8750-qmp-usb3-dp-phy
+      - items:
+          - enum:
+              - qcom,seca-qmp-usb3-dp-phy
+          - const: qcom,nord-qmp-usb3-dp-phy
       - enum:
           - qcom,glymur-qmp-usb3-dp-phy
           - qcom,hawi-qmp-usb3-dp-phy

-- 
2.47.3

