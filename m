Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140090;
	b=dgnM9K4N+A3Rg2a0+24uuroiMAO8f5Jv+HWCpJLBaU6R4dIMfE/a/MefobJf2e8Do4Hg
	 vRhxQJKtpQhp5xwERtd+bReuJ48sPd8mPn7fmyWIbs/4y061ej48JjL7+T5jSuVedkiba
	 7H+6WDF5gu+mZBeogEGeII62h6Xdzk56Nhn6spqKwx/jo+kE2lOG0abSp7pC15Sxz5Nmi
	 eyKEwBXhqic91jNg/EgP9aZeLK9OT3dSLltHWZWVTtdfXtYXNmNL5gqbRNjYm8I9WWtRX
	 D+bgevABu91DiVODClwMJLKQ+4OIh3e14KVvgr6hl1oWAC1e9OQ/3q1Opg6C7zWkPHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=;
	b=T4RFLpv700XanwFo3aWi7wlT2tAiveUPr9LBwWo141pgtHmaVJgkwSzyTGgqzAbZ+D3/
	 Hg/yw/6ghMu+unmGhyNj9ZE5ZGXiuzvr/NTVZhq2p+VnW5tNVEEjKZ+ZpIa8QUWqr8M2/
	 +m6jfPGPZ19LQRVgAIKMxuIC7jC2byc9Ga94y8INL2hLW58z6in5cGNGQ9CjyNuKnDZ+b
	 a1VCm5cwonSN4404MXeunrA1JeUzgtNC3gB7lCLMD/6MbxsQ+/1q9E3DfYBRxxRo3H6S5
	 zoKd+WrrukY4B5MofUZLdYcorBQU34oIAp1hzd8ZlPdIw3dZhv2vjvbU3NWLvZMc4FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm6iSpKc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="L1nwgzK/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0FE606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0FE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pm6iSpKc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L1nwgzK/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7ExH2749872
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=; b=pm6iSpKcChPxDARN
	6Pt4IGVkH9rDpZGtCROtV/iBSNKk8vraR3Oti6NEODgBzOmZ28yuudGCMkQfHVAX
	K6Kpqg9Nm8zxmKQdF5XCfMiBP3lxf0952jaU0UWmPaN2Krtq0lahhIm3vjgE5TRP
	qG0pe38AYgAAixm5LggdozQE4ftOB9jbWJJBw124nBEo1+WowWXVnOXYYOr1aAIU
	NH1y/Otjdy5/YpkvZtqwa0zdN3DLfmk0FXgRVpD/BbaczDgO7Qo2m6AmvE+b679S
	WMvlHb20LWE9kFG9ESdTNbNZtNnPUhitRBoPi7w+KS9KtwwweUs92KTos0l7t2yo
	+Xt8CQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33gxn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fcso325621785a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140088; x=1796744888; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=;
        b=L1nwgzK/X5qveElsd+NK2RcoseQs9F1zNTn7etPrHBnml23vpOGQNJg8dRgfNvWfJ3
         m5TeUHEj4RyTFr8oVTNLEsNAeaQzy8pi5fBXha5FwlmXUYddBOe7cGeqqakKmzvG6fQP
         KpVM97ckOVkEnSitZbnoOhGZnXCLR7ThujHYlif71GALRDY/oIjl3tYIN2vx6/FTNN47
         8CYa2WZ00z1yM4JzlV725NWolGsJ485f7TxdJPkZ6l0FJYUTFAriutdnBC62DavZ2cYy
         qcy+j9eAxiEVVb+Ztj1dxJ+L0Ka66qLw1paFHNLRamu+dak04NASXhMsZsLXBSBLXe/o
         /yHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140088; x=1796744888;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iE8owiDIT3qDJft1bvLW/38ktvYEHLHhY7o0LwWxaSU=;
        b=LQn0u5BGOpktpm6VkcQn06Hrp5Qt9ps+9PS4OIbB5dhmNjs0NCJy4OYjPOlNjRieXi
         6nnQ7YtIAz4a84a8XdyIZhM/lgAoMKkBXiXSmmVZbXjQOfT2VLwRSyKgHyBfPlEv8EG/
         intwknfiIDKDSzFGDrZZPnNxrzQCufpeMsymGVjwghAqg6UnEuqdoRhS4LwdLrluuzMH
         l+UAko2L7JT2vo1fLjnH33fcQtE9olTB9jRhLzcaC2bAFTt/2MdCHPES6c/foQyV5g+4
         Zu97TcJfgOgwC4A5TM2mBCN2rB+peSRqmn0zfXkNpLBVjVPQ0iNS+jajxczzihXdStlR
         cRCg==
X-Gm-Message-State: APuU4Z8fvLj4/++kI0V39Gg0ClGT90VNsYCmsmkhvRTkTcvYbHgMdvIg
	LMO7yn0VQdh3u3UzeakM1Sdf1P8z0uISoeBeO9bsNLcMVP6OXalA28R23v9EzGM2RHwQi3nbIiD
	3FvFQssbyO6SiJd5hYtPn5lpLZKPISRB71NhNB5Qr/2V//ky6otveTRU9M51m7k1qnx25
X-Gm-Gg: AZFdTZfmH6Tm0EDbGPSVoUcckohgUHHIgQsG8QQl0X7s+LRBuLz3pvuiSOu0ecLskT2
	I0qDVhl5Ynu/ZpH/LWrhNkFiG12N23VOtupeiF6YOKyvlXTWWVaPWlu5OPaZeL5eQy+ZJfiitEG
	8rByRaUHjYx9sjJI+elsw+S35JKoJ3v4/RbxASJGNVvh/5RCFrvyvnD0igjoeAmU/dsDNS70rV6
	x3Y8DFEOUNazYWzxGka3FKcPOYd/le3QOjw/YwL/DtKORYDxh0+XWZMU2n0BNZ2XQQkNz0Bd1v6
	beTa4mlrdNOBShkun66jxUZEA6HVP1VK7y+/5plLmEMhLKvyycLCFnbVhp3zPUBYL5AheJ0QQG0
	LsLJmboFos46xQ3C5fa5ddlD1jfsFzMVpofLok2ckl7AT+UK+tD6x3Aao8zb5QrITgK7liNAI6o
	fSZpRx2EjASMKSxwlbODqf/LKmumf78hhX3En5XF1o184Qcxd9vShbIMDNleREdDg=
X-Received: by 2002:a05:620a:2b46:b0:93f:3e45:a419 with SMTP id af79cd13be357-949ba9b34e6mr6619602285a.38.1796140087395;
        Tue, 01 Dec 2026 07:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2b46:b0:93f:3e45:a419 with SMTP id af79cd13be357-949ba9b34e6mr6619594285a.38.1796140086797;
        Tue, 01 Dec 2026 07:48:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:55 +0100
Subject: [PATCH 5/7] dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing
 parentheses to pins pattern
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-5-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1255;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jkTP9Tj2LalKIv4g6FESB2gzYeQu/1KFQnHEjROatec=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqST0D1aWfq4lMPgMn779f2Pa3WjfAugs7Y
 Z6WjmeLTASJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 w0VQEACkV24mRv5oKbM2r+8sCpe1b18sFxJvlQ6jhFBHhtszNlb+nkV8IT4J+AJKvuqkUiigy9L
 JQ05JY/OESJMaATi8qA0gGkoa74ilfXFJQCesLBCuvl3MdxzevnHg4Ctf92KZCoXeO9DgXsoVUA
 +QOWiceXuLq0rtZ02b+3CnoiO0WTm/swzeUMY9BhKf/tzu/EdXSCA75iZLQ6hze0r8torHhb7U6
 zT5CdtNnhb3yKKzQtkh54W/yHys4FBNgmMsbl7I3u/O5k0bUURE6Nhv/Bn/T+UsluZgeS0Pu/nW
 nQkUEUU6KMARAOAigCaZj+bNjda9gvmC98hUIRntUH2wdbSiXW4w3MQJzLAwbhOg+oh5sH+KGZK
 HmDtwCSQC/0Kc9My8z/VLuVI49x0cYNW7qnpEptda5plaPEg8Rd5qHsMjbCzPO00Ku+teMGLIc6
 r7cN0MwS36YC2HNZK+jIa9RgM82Td6KKYuYgu37p9iuB06NbW/vY0T+H/sFaNlCeFUaZ41K1bNt
 5P54Ql9RiDX8pqTVKhNBSx1YtqD9qoxTTLfq2yYR1gx/IXFgEdHre528E8n9VfnEciFUGi8ch5D
 sbje1W1tk4JC5wBJbsg4Z3pQ8LosSIRuS3fg/tfTkFU/cx7CoEd8VNojwp2Un80aBlrUd89i0El
 sm9AEueh8eSAwZQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: eDf-WvS5yGPrLQV07rM0U-xzs3BT0TUL
X-Proofpoint-GUID: eDf-WvS5yGPrLQV07rM0U-xzs3BT0TUL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzj7roYZgBg6S
 jED1/lOjh/nzrSBOlH27gZBfuG8bUXmM38u064Q/b1GXiFgw7wjdAskpK2TXhCtDlrEkSfWfMw7
 5OIrprl7cnuaOxlEDDDMrs7wcvcJa09O1xOOPOgT2DNPSv7BQP/s6EROwnCTvB+51b+0Fdw91Uh
 +Q4b80WqMjmw0srDAJfJTmdEr2VuLvEabhbA1UmrAhth/0L0CWaWG7X36ZQMuQipzU2L9dx+6s3
 R+lOrjR19tPU7Mbd4izHdE8fx+I2TQs/rtVaRX6CYHQLWBCzA6uJS8Pv6sz9O82flJ87gY1PX5I
 RgFrQhxBu/l9C60wKtEVNhUOaI+Wa/ktjixE7eJcNVPmZG4+LQWFUsLVMRv35gIME7MTbxLC55g
 /PLr8fz49Yz0/VSnxVifEcION5OHBZU+upVhzRwLVbbaAH/DoTJGGiv9TIzfmBzXvvVTrvPMtgM
 P1blN8fiSQmzOUhe92g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX1fjhYl+y20T8
 AzBkbnpA0Cv4V11ZJzM6mqn8WcduJXwkZuBJnha+GjbXW9WYV5OSLalXvTQr4fq3ibW9hj1yzK0
 LSmD/tI2anKn2CGMme8SkkSsfp7r2jY=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eec38 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VVo0nQLqfSE-pecUwQ4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The alternatives in the pins pattern are not grouped, so the anchors
only apply to the first and last branch and strings like gpio9999 or
gpio1x are accepted.

Wrap the alternatives in parentheses.

Fixes: d3decc70d079 ("dt-bindings: pinctrl: qcom: sm6125: Document SM6125 pinctrl driver")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml
index f0c3a8806972331a7f6affcfba45b3228819977a..747a924da1ec1ca2403bcd727af01604f4dc7b31 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml
@@ -57,7 +57,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio[0-9]|[1-9][0-9]|1[0-2][0-9]|13[0-2]$"
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-2][0-9]|13[0-2])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc2_clk, sdc2_cmd, sdc2_data ]
         minItems: 1
         maxItems: 36

-- 
2.47.3

