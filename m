Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619651;
	b=S6c0dw9tDJK4FOOKm4FLKVahLQou1fNN1G1d1sxIeYdr7pQSrnTxTkvFZ0kkgn7Ji44G
	 iE5kEo8+4r5F7l56EDkn7gP3lGoY0UF1j6p2l5vU0FleqvDQ/YN2JNF54OCmgI3D7Jaud
	 1OLJT94sJv88kJtJjZGz2PiBjOQgrTUO8mAjlB6Pz/pOi9wZhHNhaMNUNnDezyqSlEION
	 Rlq3faF+6+jDxFXcRrVbqFi2OnfyCNKQMdjDRZ+D2uXiqEKvjegPZ9fYdnIfxSuigenp6
	 9eNqo7FZu1J2WWnOIDe7uScboedfBBDpozh4s4hrYY4humfugpZVXbP20bupF4hPGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
	b=wS92xoc9ruRnCKzemmIKLLE/HCrlmTgGRwloXD7GoBQupQrfizgAzOzTXDB6+Z+qH2Yw
	 VRMhfdyZFNlo4/9B4z4m7SypthVD06HXhKS+UKi6mC6jcFnHDKCkc7jvDGMv5PCqgQ4w4
	 VelaG6UFWLOqA5zzuLrQvM1LeiX+/s3z5BtHuYLsbjxj2Ru71STL9Cox9q76OR1j+P2Tq
	 0mmjUjOMahpNsllJifP+W0HmpXdKtkCVToOwS1tdR5SxjdJagrxilz2M13yozCI3cEIHV
	 ZP2fROtY7rgH1gDBJyCmIkTO7s9K6S6TM8YhVMsqzHcwWTQUAOE4Gt8bxW4swsXEWUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXIchLsJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CAE606A330
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 05:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CAE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXIchLsJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Dci546165
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 05:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2xamIuegJ/oOulIs97YshX
	YARi7V2vf2QyDXGAOx4xM=; b=hOJZGv8g8xK3oli+y7uUx4H8DuQf/MVZtCFkNQ
	Gijiisyt3Of0I/R3nDE29CD/T5vWIcoK9x3iszI6g/Szpsb1wmDCQphElhCg0ZRS
	ATwdj28nTFp6+oZUic7ayVWsZdkLA5JWvvZdk/AIc8StoMbFPsxHxf+x3Hc7Oksk
	HzPkQufgOa2m2eztmWywx0XxfVjee03dq0QaGNpaQXAZDlknNrn3tQ+Liq7pZAeE
	aJZ7t18II0PNZUSbTPoMT96GmML+Cyahh7l9nx6U17ljjA8aLyMLbCELtVeBk0qp
	+D1XkRA/63dxt9nHEzH5cudi27JmK4gbd6eilhaztpqGKvhA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwk9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso2550470a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619648; x=1797224448; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=jXIchLsJgLveqgx8S03jh4VLKHDhdcQZyZ2VrgEGd/EDmmmHPiczwatVTqD8rqG5Jm
         31x9WVT97P54pkSIBc0NAOt/Ioi6TYehCK7bzB6r6hDGEVqO8yMRWIggt53/dmGJJa/B
         Wc/h/u8RHLsHqGPoTnyGua78sLrjFWh1qbBjSGn4cCHzNSCbwjNuhSAkDxlo/86E7wpJ
         xWnBrD8i3K3v6aU263vgW3rADFLWqUymudHKjZFcWSBjmkLPAhqixWooZMGAhF5sWUWf
         uqG0/HUFgxXfXJQuDSbylFr6eYbKlGpLrTFFgBpssfcrhoGJ34uTJv6mYdQ4p3ZkKaMQ
         4SGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619648; x=1797224448;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=fUQgimmP0rTG5wU/2abBHu3LbeH2F/MBBc1dQg2KYvTOsugDhb6cY1QbtV9bfpsQ/I
         mLdVSQ8qsDQqsA+LRXZQ2FQgj6Nqjh8CDb/8jsz5Q938brsnzQzgsYg7fGVv8YfM/NIN
         ZBpi4rTuF+UMY7l/hyEoSG0JVr1cbBROiVShI+DltiyXkJga0q/hKGGc9qmHuRScsYxm
         GAG1LjKN6XJDIestUmF4rXB1u2tDwMGd5VGz2ZuB+2fdJfew/w3mGDYUgo5j/dNLVk7g
         RggFVIIVH0N+U6a6IDh4xjJR7sXYtxkf32pEzdt8JaboS/uYx9Ya20XpBGnC+EUvqrb2
         unfw==
X-Forwarded-Encrypted: i=1; AL+hErGbrxrQsoJE7/DouTT4U2iAXN731P032/m52aU67D0DFNOWJUet1pbZb9CFsh3bUYjV6gnRxHBictsfy14q@vger.kernel.org
X-Gm-Message-State: AB4q+uGG8bE9pwZBP/y3DcYAHRyhxdq/0IKhgyMLwd8immc8Qkk3E5tu
	32IBjvWc+qPMs2AFexNO3V06ISRupGy/7/YLe3WQQ19rQOb2qRuQE3omNU8QRfs3e/kXCiPOtns
	BiumNjMUEww/2TXhNNTeqGfx09UiZ4V28MWRIyDR62a92/sR9KBbXFPopKFrBbrNu4SJQ
X-Gm-Gg: AZFdTZfcYi5IDCzicS+RFA/B60t8QRJxGqIRbu7EW0ANTnBd6iWl0Vf86j+T4m+r5M0
	LHE43IbCY3zdCpx85/1gwX8Lsk0rmCAn9dbY73dVt9Kbng6jXIS8DLVBYjyNYIzWUrb/ODvHVG/
	cQBK89i0xnC2d7yi08j1JC8x+QH6JyOZWjCQ+8TpVLVKcedYBldZ4Z+zXoIAkZWtc12idxFJzSJ
	z3DTl/L4OJAwH/kU/Jcuz3fPraKcdVXcQf5bLmPpr+pJGN+MMsKJ87Drll7uE+E7p8+WHeSTYai
	Pk4A3Esxr9mHwEKhSnpeFGxY9BjuaQmYwBGYfG8sQC62QWFwl0ROarbB59jy0lNdninpotpDfsF
	9Krx+t2ZBUf4OX1Uj1hMJD4AG71JmTwbosK0PeY3DC0U8Nax9KkL8SV7nmvr2/0dbfOKl7DWAyU
	+oInvwtWzBkiTTB4GbIRSdOF2Aexp0
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820440a91.65.1796619648209;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820400a91.65.1796619647673;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5306576a91.0.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/8] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 07 Dec 2026 06:00:17 +0100
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw6CMBBFf4V07RBaxRJX/odxUeggYyxIpxAf8
 d9tIe7cTHKSe+/JvAWjJ2RxyN7C40xMQx9BbTLRdKa/IJCNLFSh9kWldmC9A8cOOusI8EYvA/X
 WmrJtS12VUsTi3WNLj2X0dF6Zp/qKTUhLKdERh8E/F+ssU+4nqP4JZgkF7HW12yqtLUp9HJjzc
 TK3ZnAuj0ecP6vI4zjFJ8JqF7VhhBSicMh6fARIHqkKGRufLywwqCb+AAAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2922;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8ublTxAyuzLXrbLWX31Jfvm2kjhlCfDdkGvKuGfi6w8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1ojlWPztgYdz+lSumZBr8gChC7KUqHAdLxv
 qj7IHn66+yJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aAAKCRDBN2bmhouD
 1xOLD/4hjcJIIb9W+UgdRkgrRMSQ16OCmEJXP5TJYMnEXYjZN6xhZOiv3fX5gL2K5ztzLaxm5Gb
 OAxw9Bp9V6Uu76oK06CMpxUUwg0QRvPkPTx4ORoI94s/rLWl1U5vFJjlug8mzth5t5BDwAHtbof
 tcx5MLZ9m8RZ859tlC0862yaIdBLzH+jWsVY3jIBZy1WLLh1vDEbVv4bX3QOVDemFrmdHEMOHFy
 WR4saWJ4Q2iuZ41JpYInxndk1JtVDJPpZKJWrdSMXbzZta3c+FvzrSQ97yBNILznJYp43f64URN
 gpfMT4aMGaYGyvWjkWy2tGhDh6Zm9GEgpUv4QFqSLyUy7uRuRdmucnOD7jp759yTZtW45BDWCdJ
 GC7477I17dn7FhXYR5fd79ZnJQsOmrmjm+ZVoT02IVJykQzNU/A9TRZO6IBVjppOsnqDJZnhgGZ
 uX+qED7z7KL4jI/6QdDB9AgDmZQBznrjfMB/bjAV5YHHKHen3p+eFKcoOEW4hDibGzftK+lAxvK
 ZUj6bNJai/fp9TCS1vkT/bkHJy5gVqIyYS+Z8cRlLzqjwGNh07gE819qDIhO7mqfuknNHau2AeY
 TEXTMHyBGazqIXGY+Z54gRWXQ2Z2vCWBsSHgURx4u1XKeMFIS1AJV9RtlM5xBCueMXTdJ9NzOpT
 shtFHB6v13/OxjQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: 7WX4n8PHqCxD2_dE4fIZZBPbfsKUXF-X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4TAxh/Sx5cDz
 rltywz4Z5WCgvKnBCI8LHG2Oam9GGAHPUjlmAPCtG6riZgNQtXaw+6nucmxOWCgRqcR6aKSDqrW
 EyNUi11wLklLFpYq2mg9BaJBC3rwFc8KWD4dlHlbX+7duYNmqTDY4wBUcPsTQQ84vJmVtZAq71N
 Efo4Jr/Osc7SKQnIZ4vquTDBVIVsxvRFmhsl5c4KS63Pz42am9zU4IxjHvRFpVYxv0+Z+sSWMS8
 twcseiHQy6PSFWB2OHh6NlEdVD7yJ5LCzT9E5GryaU8nCUxTnsbwmCFO3nRw4D2ujlpwZayrLVn
 acQUluQiYfHDtHTsfZxVZ2hX2zyXom+kZ77LaCDIdenFShopyvbJXUkDUNHgVB3yLeuxBGcUkeS
 U/MEdvkWCY3E2vUNtiKXJs0/zd0bCySQTurtxfcKIc4XtHJe3Dy1JV1XCjVdINq4b8hrc8YDbp2
 hqRIr9ajAgqwDMJ8+Iw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2F9TvbxiLr9xKynHWmIA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 7WX4n8PHqCxD2_dE4fIZZBPbfsKUXF-X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4XY99UNygH9j
 mC886461iiGRgSpQXOo9wkGrnyCGXkO5PMKogp0G7yBDetyFb+mi8wL1p5N1n1vVtLUI/GnIj7e
 1HNVfzPWxa8nIqDAcmtlWH48XLCQ4NQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (8):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      |  96 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  71 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  94 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 149 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  28 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 740 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1570 insertions(+), 29 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

