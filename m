Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032066;
	b=erKQxGhWMUxuE+j6kAhH/rVvVOB9xGitPGBsuP7uMI8OAUeF6nYfGO0W5PnMO7x2yXNw
	 T+n15O4a0djQCvKvSO6pZjRNigtBV8zIEhbLt6y3MgZtcGFn1s3sHx/8+jnW99N+bJoDk
	 ht2hHWuDtD8NtzcPh9cvTVveTlQIJg5PEdCstvZ0WTEhjJ3kum6GB14EFpy6KCb0THsdu
	 vACVNtw9ISjbAvmZekRnpYxhZOXP8LSdnjp6uyA6udgtG5DtVqVZpfnbVLDCK88hP9Vij
	 0LuOezzqGriAxiwfyWXSTucSiOk0nZi2EHIH4CH1WmICo1GmBzyp5iI3HxyZSPSefnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
	b=gb1oFxmUnsPHZ60RAsE/g6KsjOzMz0syqzjNYm9B663poQgl4pT/3jOdtwEDlNOwAnuO
	 o7ynIN1UNz0N7NqG2N2ezo/qolRzhFEXf1/iX1grFxZSE0czqt6XJCfU5PYKEFpe33uhd
	 iH+85LrSRV5CJPRLtd79aUj/iktOZrXBE+ryVQjDwtvMWM3+qTcvaMCRBXpCgF9VnjXlt
	 988kA9NAc9tut6IZZiz7ggpNDKoLNlbO61UeSu4/imybqrT9D4ayO1sdJSfvCjOwPREaF
	 iL1QhkF5zdF/IbxUeLbfQ/I6U+XYj1+/wxypzM1Se9Lb00Ouuly446BvK5skrcsWfIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iH7onXC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwf6WDQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C12606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C12606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iH7onXC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwf6WDQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VOxx1359214
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zkzpw0FWDTU34WMHESXNTj
	F6g77hYHXw/dRrU/Ak2kQ=; b=iH7onXC1fNRjzvPPc2lTtfkgUP0EWZbMGGTNme
	y1pqZ6Te9oWSdAWRY3GktPXugzlBZX4+8bmj8V548bt6kZFI/hSviD/f0YMqHUJx
	PiwP5qPO2OQ4V+MGoS5F5YhIWFsf8MVkd2nqFXQfRObnxUxlbxuHLITfEXoliZCO
	DIv6VfQ0EkiL45yIbNrbkzOlZKmNquTypys7zTLp5qkQeVuK8CWcrYKzrpwfWYG+
	ZEn60+QQHrJcwg+4XCMPvbcrP7KBitKV2x1HJO9DruZVHC62VQnpvbQ2g4MeExXK
	HNQtAytTBCpPFWEgreKySJ1zvCQSNSxsDDdtveFQPT0+Yl2g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dk4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:47:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso59777085a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032063; x=1796636863; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
        b=aGwf6WDQuqS3jXpLG0p/NGXc06od8gfn/jL4we7ZRxa0XysyyMg1TfkjU5OWCJ8ekO
         +7FmVA1upcVq3aDQrxb2QFJ+in/ljyBCZRPF3a7v0s+XrB0w8wqUcI3Hr38XJ4e6ZHve
         vn4/zDPRu+H6iVPzozz0ZZgFwfY3QC+AUZOPtkPxaSzKHiyLrM4R54GbAcgVPmlcbB7C
         vOHcI5LrmuFUfb1HRYMmnp3AvxHtTDWgSt5NxT5tL/TBQN8y37g5u+ZvQEly0NF0KbBV
         xgZkgsLhRJGGv1fm1JU4fmEUidL799c4HI+Nf79B7WMcniEHkCQM+V7/YBGNdE0zUFMB
         18dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032063; x=1796636863;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zkzpw0FWDTU34WMHESXNTjF6g77hYHXw/dRrU/Ak2kQ=;
        b=h6quRgSsH3/rxSuyHGPMQiXU9wmo+F4kElpaowITPqtxWhR+odBdyiVh/L0SV4Cn8y
         Yd3iRyeVXSmx3aGe+aBgVkoUcafpivrQAcJf3fL9c24KWIWoiagQRLd26AFPG9ywfsNm
         J7YmdruQzOB8htQ6XNFxaVSfdKAM0Gd2HktQZvbBVEPZ68yMj6U6ZTdhXbGw2ewkTGNv
         rUyYuSneTWPEzvQmL0o9eoIy+GX+lr1AafFysKjuUe3qk4pufThDNsBWQVDqL5iPfdJ9
         izIya6zqQxGY/jrVy2Ds9vk5RVmD0VFbiPj8+FCGO2fSmpO/t7eLfd8fZ7puG8ObgIAT
         Cg3g==
X-Gm-Message-State: APuU4Z/aDGqz4akgZgFVjmF2CrRk43R+mr8/yz2rM/WumZ9MlmMXxNc5
	w2lrw6LTL3sNN6PVuTc1gtaTq271BHAKHMALemKtAwnSmzO4DDugMfzf5U6c0sS2h+2RU5+zueq
	2XT9zRL04/6rOrQs0nZrGcoA21BPB4xwt3VM3+sC//uwWXkA/qRIanPC+xvy3AKA7ul2ojH47Wy
	BG
X-Gm-Gg: AZFdTZeeOAqQBuKZk995rk99rN+YFU9os8xkHmGIYjC7DJw+AcXk18obTd8zYgH1FA/
	SQKZZ9k+N5m3qcE52Em5Oav+V98m8Xgdm4gq2cZtDbqWCs+WaZVwNB8ta6zHWQyNtqDWWluAZgD
	+IO17lHc8DO66VwfQS7rcLsoFeW4gHYOUU1aE8cvzcn0DxLhq48ry7u3FsdlLFjO1bAOx43IqFJ
	ehqZmwJ8zzdOeQqUvjOoFNjB1fgtLoE400SRJnUjq37hTR/XYpMs97aNku4+gV1p7zSK0uMOwve
	gPMU0IzcGMjIA7NaKptB9hrvDIFT8Y/wL2Tt15ziQwaL2dboS7dQkCDYNa9z1z93U+Buti38Npw
	GRu3TYdkcWr7SD4qtzQF3wHcw47DkoMAq+P31OzvJBc+Iomxlj1CaWNsp/962cx+Vo5VTdQTbp8
	IakvQaSxlDkjxSwKKt+GKx7S15EEOHbDT9BQxgYpLpy5fCMytZRa2kHEY/7i4QX0A=
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id af79cd13be357-949baa151a2mr6328565485a.64.1796032063467;
        Mon, 30 Nov 2026 01:47:43 -0800 (PST)
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id af79cd13be357-949baa151a2mr6328562485a.64.1796032063002;
        Mon, 30 Nov 2026 01:47:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b39b6sm850814515e9.12.2026.11.30.01.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:47:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:47:35 +0100
Subject: [PATCH] dt-bindings: watchdog: qcom-wdt: document the Seca
 watchdog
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
Message-Id: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADZGDWsC/x3MPQqAMAxA4atIZgv9oQ5eRRxqjG0WlUZUKL27x
 fEb3isglJkExq5AppuFj73B9B1gCnskxWszWG0HY5xWQhjUEy5M6xEV+sV6P2jjCKE1Z6aN3/8
 3zbV+6oBvC18AAAA=
X-Change-ID: 20261130-seca-watchdog-c5b2556013ec
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=1pnHxQrEBNSKtSMrliU3K6kUxBqaNhAPO3zeLOyv37g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDUY9mYJYiYvoL0Wh0iOPLE/BtPOMFmBs4ywMu
 D1wMn7I58eJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw1GPQAKCRAFnS7L/zaE
 w49bEACMAjMFlN7BQ8EDZfx6YsQU1Eb6U+10gNAeA6Jb2Lu465EtzAnIbJ755kjLLgOh3mPpK+b
 XODKGAMgE04Uqwa4lKFlzaQ9cJfDxUBdbBGdKXC+xfsxD7AFKzG6nsS909JO0nuIR7YA6G4Ut+7
 NIw0jhE2ae2PR92iuwOyYJ9tz0hYcCWZEDJZimN2AWdiDkAzvkuXcy8jfuWb4A8E7p5fpJ9kS6I
 3iwJTzk2F1CSk6VioSShoFGX3ciLsa9rYyyHFkpjcyjg9ZpGX+3LawAlAQjRuLx2RQlJJwUXhSS
 FXszZjtW6x/JDhZTPHK0Qty956zHYyNK1dk2GZb7qKXU6wHZpfsBUPBddhtCNV3ShWz1Bcd77nW
 piVWzbPxF1QQXqnjKnFo/MMgiZXB9s8MrWxsHmhQEMFwz6rWAWdcbmEyrYLnpYNtMExUDdFDAsA
 Dq2vQiBG+d1oEyq1xc4Kf5MZRtY871hw3s90kElvfwkI5+iPZtX5cacaQ7Dla8gVpk+Jjs2BAW/
 uBcftqQhfiDL18etuHmNs1jqysCN8pDpnICd4haKCLMPGIfKnYPDx9mdSmORF2gx5xMzOen+uxn
 PvgfeXk8LBc5srCXda+Ml9/tYu4GKExAPrrggOgr3eDw263bYqGb8wR/DhGcXNC2D7tQkPaQZVa
 oyQ3L/oZAy46RiA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: E_LI5LJgo-m_3VbMQUOd6Z33I9XlOcoS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7N0iiZq1Zsn2
 yQCQuTZsudKuAzwNdkabJNz7KC7ZACUCyD61h8p7ySkD4ooc/xW2niqK2cmHE7JirLA9qYJX4pw
 DWjpu37ux1HKS0IR6gnu6TvmpACnOo4=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d4640 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=TpopLEdKQIWrdsiR3d8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXz56Grn3r7j4B
 qOVf7zv4u2VmYI0QDpZ3IcC/TWfBuPfymVmv08f/K2AAX0X40F0ocUvQMNzsEyKEJxWvWfWeqOL
 n89ZO54usY3hSfFbrhUKzmUqkYFYKGYIFaVo72Ej5GVGXQnP2Jt94Pn5piAavedMDRe7cerjXk5
 pzHIAG37ETvd5hPUQL4DRDsdAL2hMP6D8iHK2p1z0NHBSIWeFk/MtvBkEFljWNue95sT+VDnbSa
 t0XOFHiMgfAYhPNuFxlEbcxHT9tgA+dRafXmqv44aBafsxNz+cADvGtO0yPXYNxpV6CdhJ5m3Jp
 LlP85r/RqGbnWp35lFOu766/PFj5gYXGQH3I9TVLyiQ6VZ7ftM2QbGxuS3KUkICHYF18gHhj46B
 QSvkPTX3dB6xor/jS0JJaYDUKUQcpyk7YwcbOIbipFIlneTfRCsr7GaG2OIloV9whqJI0wBYasQ
 1h8tthphP/TgS26WwUQ==
X-Proofpoint-GUID: E_LI5LJgo-m_3VbMQUOd6Z33I9XlOcoS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

Add the compatible for the APSS watchdog on Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml b/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
index 768d8064ea6995c706820aa78b604146606cedfc..c026d516a3ba17c708a93565a17f2d4db98d9a71 100644
--- a/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/qcom-wdt.yaml
@@ -46,6 +46,7 @@ properties:
               - qcom,apss-wdt-sdm845
               - qcom,apss-wdt-sdx55
               - qcom,apss-wdt-sdx65
+              - qcom,apss-wdt-seca
               - qcom,apss-wdt-shikra
               - qcom,apss-wdt-sm6115
               - qcom,apss-wdt-sm6350

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-seca-watchdog-c5b2556013ec

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

