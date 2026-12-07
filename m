Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619639;
	b=w0Oc0BmbaRQqoM+g32Zo2Fv6di+osdWor0z5LgA/j2F9kvY9qnPbzvmSeeEcQWxChzl1
	 NfYTr8s92ebBhXpe1clKXXu1I7VstCmCUFBUzS9FJ2aOqZUW7anvoSOoMBEsuULPyLqZj
	 /rp9MOT/ExQmUOkJWRuB58kKlLgZY/P7g2ujUpYBz9+5n8sIcCBL4mOVz98LZifqy60Y7
	 d5pFaLYHA5jgqWnO9LuSHZ44iBxXkT3FVI44383FhSMJm5sXL8+31Ptg9PvAN+rP21br5
	 Qh0yN5ds5A2yr50UkE4KHHe1zs+kZ87YRpjU00VOYSzrlxYUQtwiBpKVzTMT4thbCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
	b=uDZ3KVVabvq0ap6FJ5RE/YU1TCnOo3MOzcoEN4hRcS6PPp4Pen897ztQZh64dQ5vpFfR
	 IV4LZ85SX7jtnw2Er9xJl7ZCD5isRiIoFPza0Kr1DKglwoIN0OSRz9NlMIQL7QdlJuRrX
	 Xxt70VuW9EpYArXAWvDyti0twm2UOP8/5l1zzwYVlWhaK02cFjLVnWLMlL92IVt6S3ecK
	 4w+hnf11ctqOdCiPL4Uxrdg9mZn2LjibnUHsQpUUxjPt9BKXObB7A+B6uvLRgI7vZHPLL
	 52qUrRpJxrc8tBKAauXw1xcMGQ8zPAj7EDOgwUGfMoazQNqGfMaBtEtTRq7/oSUxm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxc7VyFv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhOBsjUQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA032606A326
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 05:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA032606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxc7VyFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dhOBsjUQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Shi1963660
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 05:00:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=; b=mxc7VyFvzWAmnB/t
	NSkE2DbiIWswROSvwHFzAYmNk6Ozr5bFcWAyfK3FluoXLeVzoxu748AKtxGv/81H
	JAz1PUi3B2OBCrHM6ObScDWo5f3/EXzfwy33udHkJZWhhFYkovLFn5pLlqzUzEij
	W/sa3FiUqqvLrthQUIQ2BpXshHuDGoJ1JUJkNNiKcAcPTJuK+Kj7izob5Gi8LOFB
	tkXkvdRj3nRd2Dcro70PqIdq9DMQYnDQVKHI/9GIvr8kOG70xy6j1ZoA3OQkf2Tm
	9pxgteXPrkkK2KM+AF4jxNVhrqdmEOkwv59JBHU1f6CNJ/sj2ganYmLv89BrI5dS
	ZpO8yw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5mcy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:00:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso2671827a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 21:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619636; x=1797224436; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
        b=dhOBsjUQb1885gNx62sG/OspJ9t/r3UP4Z9Lz/Y6CKRRPAqbqDbDpd7tzEM9eRBxG5
         edGwA2RchI+PJh4VdfDJl5agUZheWnCPu6TxSAX64OlLEAFfzEuXzYXHqZ83rzdQ9BuX
         nxco6GlLsC7JnsYcNLh+D+eqoUXIRCm2GHDRe6tzSBtzvzaTMyYCXgPl0yoxKbKn/XdS
         UiKo3fCzIZpccFshxJoDXVFfm8fNlsmAK5DWMrc137lWTWmxD8WkyBBr6bspzZcJ1kbN
         vjHgwNwyvrUaCZFUlNaqvxvDwrpHKnCL26PxVvxWVIdIbZat+aEYZ32pl145FVQliVYq
         A1kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619636; x=1797224436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bTgdDDUPwoHpADo1truZWOYJaUruap6Q8J0McfIhID8=;
        b=w14+EI4T2249XC/2edxVNBzYxU2433g3EBak8zGs/aaqnLENz5ZKRxJ8Xxr+wmAIdV
         kdd49ADLAkFge1iV53/Azl6t8JdvbxhT3cENBnKIblWftAfrZ8pS+E2ExHVigIeEVS9M
         7YKlhBxVm11ZaxOS85j2Nxv8F+vxduOF5ZIZeizWsm2nt6IIzDwA4O4X3BabZouzF/IW
         n5HlWMvKvJXyr8VqJeuIFUK6LEwGVjd/AMI4FkSz6wb1F0H9sTJOGnH+Wabi21FVXmNJ
         UFNiylxSWHkiT46IzwdseDp/iblJI0YSKSOunt2hWkYPPNN+5mek+7BEyqeTmmB+UeEj
         8syw==
X-Forwarded-Encrypted: i=1; AL+hErFnj/+yPXlJklVn68HdwCB9R6o+VDtZr+HFPTzKJXtpDzrBxQnurTjQkAPc3ft8V4/tv9SKkC2Se2HHwaEp@vger.kernel.org
X-Gm-Message-State: AB4q+uEvUV5uuDpLFoCWV2B1szPjZjHYxBtQc8hBKQ39S5drsX6MQOJV
	3D6hYty1yOrnEzSzOHKtS7e5oknf27aEXjj7Y0PPy+uf5YcH0wE83Gfurw0Ovb44bPDP/HsAcRV
	tKaWyW/2hdNbrYRFs/K/Z/F/NYnDTuDtFgUz4ElffN4UvvA8UyTvr8fvduatMb83omI5kM2MglO
	SO
X-Gm-Gg: AZFdTZeMI99Z5bvvBsgHXdMrrxqYZG5MG7sfzUg+xlAX8KotbJo/SjC0cGjYPwdKNnK
	t7BUgI2gni0jqUoVI7K+AOHAevio1BmVandEZUziIB+j0dhtYLN2R/8Gzr8O2pXlC8n9HcupMau
	1dtohbYJXpb+6cpekwQz7Ju2TtaECJ1UCX19WabxCOq23Vj7MgDU1vTiR7cNeCODXv1orpktxUW
	zMqTQAGG0ayavUVrUmdlTRGhpRwRCjTj7j419879LOo1dWQRDNtIhK/+pz5TM9nGOQuak8jbbJf
	h0kMaZMBL3jMcd6Rjz3hJNcFlxzdQHF03vBbtFhTjzk67C3tnDIYV2iUMOtG+FnrCrD6//bxW5b
	tWHY+wJrVPbfFDM4B9jpygq56ABplqyvUdcyZOXFI+pjuzwMjFINh+/PoaswrKxi8Y2+vglATtq
	6B/gFZr+6omBB60koC6a5mp0V7mL1Q
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b5e067da2bmr7359183a91.40.1796619635850;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
X-Received: by 2002:a17:90b:534f:b0:3ac:8897:7baa with SMTP id 98e67ed59e1d1-3b5e067da2bmr7359148a91.40.1796619635357;
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm20044025a91.16.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:18 +0100
Subject: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7945;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=v1uIGRZEKL/g1PmSJNurDpT4iOUGETkcKe0Ma9HtahM=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1p2uyWdRJLqjZWiADp1yqoWLr5ujXlzaFQ4
 Ho+aEfxXXCJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aQAKCRDBN2bmhouD
 10ZmD/9DOKSXuIektyMgJ06508smTQlfN2zECoQLMDTiRfLzZW/AdFDbN+tNrLx+C76CYRsCIXI
 dRb+MlNFcafKUnnK9J21BF6tUdYUThnO9giyOcYq2pvmUOK4c1KiGa768O6qGJ/By+vW8eb1ld6
 IlrOAdzR9qdDuG4aWF+e+WO6cGJWCqZ1m+DMNmKIplby+bzshIicZciiKdVM5Z0Ar7QrK6FVKzx
 NkdxKUvkaq/2kEQvWyRMMaTjM/gBDN79vAbRWyAAchK9IgZMm9u5U7skTgNHoDya5F/Bkhu25rs
 48ViznJ0j8jzNTV24SfoBtv7j5A8xLk4WkvR/gT2XtRU6qhqia7vFBSiX0tffwsjXxwvqBTTrnw
 D8tos5FChamrMhlP7kWR+zGWkxf1BFGk86bm+/Ms44/R4MsTHeFcaOyM2mDffcqxWCfZ1h/nWnK
 tzxuxp0D/LcmW7ebbTzdLN8d402x5FtMW/GywuCHFUaw2Bgn5b4pObqOvMjW2yOO0oTagm8DrAA
 ULd8jafFS3YOt87X8Wjg7mLQu5NaJQ5ABnr//eSRF0DXXQ7QK+23Cb84SOB4ZVexDHQhJ8YKciN
 /GSspTLhVYBeUelM5fXZzpBzBzyGMD4zplxsfU1eLVCfYGLt6Hmwfp5FJDqrc723vPjOhSpObgV
 KgEAgoP22guns0w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX7b3l6ty5KOU9
 trD+Tb09DdOCPmduLJ4HIzz0jPh1UWFw37CizxaIr5h9fXJdE/PA5DFyMZKgZlt/OqRHoBHYzG0
 NaxqFtSjCAPwTk2nH4L9FQkGR6DmTKjepTZIFUIaFtyQK3jZ3UW+XsVtyNAKUVIpv3M+TKyxgmI
 Oxnwm+jjBXmzRAqv1WJVSnZh/kQlTHXlepnfdavDamM35b+bJR8hOit1PqM8J8tOYQYumxSaKup
 pSbUVnv8c0P+1C629FePhWMjq9PHYoOfR2KlcFqgarYDCnHpKknF8/UK1kWqR1pbZhPpCZMrqfv
 KZybziSmMXFYx5e8M2R4Ljy5uoNzi0fgQloESrHUinBXXzsoExswgKpzn0QzR8xK+DyaVLNhnpz
 T+rckbkqGQQk0yVewyIXS6tLgwfc3fHJ9mVlM6/6KXx/AitHU36dC46qVJQRB1SOyo28PpIY4zq
 8u8Dra7JOazYWP4/48Q==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b163d74 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=U2XnKTW_qBCVAJQLEIUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX4Y1Y6CyftP6t
 g+3JY772eR1T/f8LgoXfcpcWD7HsAWN2qBObh3hra8qJyZkMFnyUXbDmAZSR5NoM5QNZn/OzoEd
 fjsu49YbPNlM5srSTvER8U/kPw4LcAY=
X-Proofpoint-ORIG-GUID: rf3p-zxwBL3fbUM7Hi8gvUd4IGQvZfi4
X-Proofpoint-GUID: rf3p-zxwBL3fbUM7Hi8gvUd4IGQvZfi4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011

Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
previously present in MSM8998.  There are just a few differences in
hardware, mostly about handling clock reparenting, but more notable the
old binding looked incomplete, thus devices could not be considered
compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
not include it in the new device support.

Document also VDD IO supply, which is providing power to external 5V
elements, like HPD pull ups.  This is not a suuply for internal HDMI
elements, thus it is valid for older variants as well.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/hdmi.yaml      | 67 ++++++++++++++-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      | 96 +++++++++++++++++++++-
 2 files changed, 158 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/hdmi.yaml b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
index 02d27ccad024..9042d093469f 100644
--- a/Documentation/devicetree/bindings/display/msm/hdmi.yaml
+++ b/Documentation/devicetree/bindings/display/msm/hdmi.yaml
@@ -20,6 +20,7 @@ properties:
       - qcom,hdmi-tx-8994
       - qcom,hdmi-tx-8996
       - qcom,hdmi-tx-8998
+      - qcom,eliza-hdmi-tx
 
   clocks:
     minItems: 1
@@ -35,10 +36,7 @@ properties:
 
   reg-names:
     minItems: 1
-    items:
-      - const: core_physical
-      - const: qfprom_physical
-      - const: hdcp_physical
+    maxItems: 3
 
   interrupts:
     maxItems: 1
@@ -62,10 +60,21 @@ properties:
   core-vcc-supply:
     description: phandle to VCC supply regulator
 
+  vddio-supply:
+    description: IO (e.g. HPD) supply
+
   hpd-gpios:
     maxItems: 1
     description: hpd pin
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+
   '#sound-dai-cells':
     const: 1
 
@@ -113,6 +122,12 @@ allOf:
             - const: core
             - const: master_iface
             - const: slave_iface
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         core-vcc-supply: false
 
   - if:
@@ -136,6 +151,12 @@ allOf:
             - const: core
             - const: alt_iface
             - const: extp
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
         hdmi-mux-supply: false
 
   - if:
@@ -159,6 +180,44 @@ allOf:
             - const: bus
             - const: mnoc
             - const: iface_mmss
+        reg-names:
+          minItems: 1
+          items:
+            - const: core_physical
+            - const: qfprom_physical
+            - const: hdcp_physical
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,eliza-hdmi-tx
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 6
+        clock-names:
+          items:
+            - const: iface
+            - const: core
+            - const: extp
+            - const: phy_iface
+            - const: pll
+            - const: pixel_src
+        reg:
+          minItems: 2
+          maxItems: 2
+        reg-names:
+          items:
+            - const: core_physical
+            - const: hdcp_physical
+        hdmi-mux-supply: false
+
+      required:
+        - core-vcc-supply
+        - core-vdda-supply
 
 additionalProperties: false
 
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
index bd4ba91a171f..089bc139c395 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
@@ -63,13 +63,22 @@ patternProperties:
         contains:
           const: qcom,eliza-dsi-ctrl
 
+  "^hdmi@[0-9a-f]+$":
+    type: object
+    additionalProperties: true
+    properties:
+      compatible:
+        const: qcom,eliza-hdmi-tx
+
   "^phy@[0-9a-f]+$":
     type: object
     additionalProperties: true
     properties:
       compatible:
         contains:
-          const: qcom,eliza-dsi-phy-4nm
+          enum:
+            - qcom,eliza-dsi-phy-4nm
+            - qcom,eliza-hdmi-phy
 
 required:
   - compatible
@@ -79,6 +88,7 @@ unevaluatedProperties: false
 examples:
   - |
     #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
     #include <dt-bindings/clock/qcom,rpmh.h>
     #include <dt-bindings/interconnect/qcom,icc.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
@@ -405,6 +415,90 @@ examples:
             vdds-supply = <&vreg_l2b>;
         };
 
+        hdmi@aea0000 {
+            compatible = "qcom,eliza-hdmi-tx";
+            reg = <0x0aea0000 0x1000>,
+                  <0x0aee0000 0x1000>;
+            reg-names = "core_physical",
+                        "hdcp_physical";
+
+            interrupts-extended = <&mdss 8>;
+
+            clocks = <&disp_cc_mdss_hdmi_ahbm_clk>,
+                     <&disp_cc_mdss_hdmi_app_clk>,
+                     <&disp_cc_mdss_hdmi_pclk_clk>,
+                     <&disp_cc_mdss_hdmi_intf_clk>,
+                     <&mdss_hdmi_phy>,
+                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
+            clock-names = "iface",
+                          "core",
+                          "extp",
+                          "phy_iface",
+                          "pll",
+                          "pixel_src";
+
+            operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+            phys = <&mdss_hdmi_phy>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+            #sound-dai-cells = <1>;
+
+            core-vcc-supply = <&vreg_l2b>;
+            core-vdda-supply = <&vreg_l4b>;
+            vddio-supply = <&hdmi_5p0_reg>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    mdss_hdmi_in: endpoint {
+                        remote-endpoint = <&dpu_intf4_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    mdss_hdmi_out: endpoint {
+                        remote-endpoint = <&hdmi_0_connector_in>;
+                    };
+                };
+            };
+
+            mdss_hdmi_opp_table: opp-table {
+                compatible = "operating-points-v2";
+
+                opp-150000000 {
+                    opp-hz = /bits/ 64 <150000000>;
+                    required-opps = <&rpmhpd_opp_low_svs_d1>;
+                };
+
+                opp-300000000 {
+                    opp-hz = /bits/ 64 <300000000>;
+                    required-opps = <&rpmhpd_opp_svs>;
+                };
+            };
+        };
+
+        mdss_hdmi_phy: phy@aea1000 {
+            compatible = "qcom,eliza-hdmi-phy";
+            reg = <0x0aea1000 0x1000>;
+
+            #clock-cells = <0>;
+            clocks = <&disp_cc_mdss_ahb_clk>,
+                     <&tcsr TCSR_HDMI_CLKREF_EN>,
+                     <&bi_tcxo_div2>;
+            clock-names = "iface",
+                          "ref",
+                          "xo";
+
+            #phy-cells = <0>;
+            power-domains = <&rpmhpd RPMHPD_CX>;
+        };
+
         displayport-controller@af54000 {
             compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
             reg = <0x0af54000 0x200>,

-- 
2.53.0

