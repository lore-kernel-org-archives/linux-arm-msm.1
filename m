Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861836;
	b=M6pSw+OSC5PhTZ7NgUpDlfz5Swi9QuoDKLtOCiukr+1d6RLquIKF4YMJvuJ01LWl1C0I
	 MPeHNsqWGFIDZwpq5bzJ4Ltzw4mFFTiguUO0ROpAFMvY6rGnDM2jdrtICLq9XjYVCpxXb
	 dRfDRGYL/8ApMY1Q9Z1F/QvGF9piAFd0XfYh21NAKDqOizBaBI7RRvew7OI20ihi9rjZJ
	 ZbYKgRlq85CPZ+LOKcKkR+F5vfdW1Gso8dGaXWDu+YfBMU9D7I2NMCIk4umvmC4qmvFKk
	 Xam5W4/LD/S2bC8GSgl02Cl0wKhJdbDzxaAmeAznaCLDd0fMHrtLLRk2IIUXIdVp2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
	b=lrS8FxoL9PbbePJAKQC1gtW2Z8BEn0ofnR/1tG1QQ4pgiF0pLIjaFeHsTEZrKjDPfumA
	 QTPYQhCWqUvhT+keEPxYVtZ2UftE64ozWn77mSo19ggrNi5WEJ13OlS0gZbJNoMBJR6w8
	 j6KkxdMA6M6KDH+C8yikJhcZREJWrFIgMy83cBogKXWgKAFEdeCzdMy25Po0fiPH/0gPI
	 aXZABQq/n2ef/ygpm68AX1Fg/lSucV6ZOESMJBNx9h/6xKLTGSmLV8+uDhYq6iseU/w8F
	 mur29o55xWM139BNf4xuMNWJUTHo4oRdcF8imE1ekwg+t7OupqaUn+4VBPYKXNlRptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXjcc3Zu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EA9606A33F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88EA9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jMT9XF1R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXjcc3Zu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAhq2925771
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=; b=jMT9XF1R5egcbibR
	2KXkBSwwBTPsnm8e27tA8NKwn4ku4Y9NLgXR58gXhJsFpcFTJyn2iOBlvD1JRoiD
	H81peotQZk50SyakCRlYSso10K53r79t4GsiKfjGCtOWzXrea6pErT61FM3vhMqj
	GHhqRiok5P8mYmpJWpvJZH5KDP3Bfll5RfWX0u/GnX2wUM6Ac4pjLaZ6LsCxtPrn
	JoTe9jcdA9Nkr2t/klPMzwrLGrfToZG7tbvfu3AEOdJJIXWD8sgTdU2iH2qOQtUa
	+SsEdZ2GxKS6Sa5HeUToJSKno00aRoEAEmJDalvL/lkKQKIjgPPb8b3EeZ8Qkgik
	fkezIg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsef1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:03:54 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1d8210653so471777e0c.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861834; x=1798466634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
        b=gXjcc3Zu5pmF3r2n90mOKqMDUG3a1w3V1FUwjUzjPpy5EDIcFipwu7GxH8u8WdKzRp
         35XCDjkrKFcpiPAlcW29yfu2fYOqrR/q3wFg0o1DaWg8SjMD+PqjycqxMn9SKECagLLt
         af08fk/ejVTUM0rB9SaLF0GeX7LX39RKjJceUKM5mreAhH0E7NY1Z6GzF98l5Yi1gRm7
         NEyLOiPYvvfL5DZwjFL6F/k/O5UZWHoWouCj1CuNMRPxPGvqkhjTvDo5nA9a4YcO20sz
         oxcZMAqAJcn/E58eCFM48wCuVJ2doAZb7ko0/ZVQRAbMa+AIeKnmkY04nCShqQHR4Nv1
         hgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861834; x=1798466634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZZk8BqadcVRAzetqjUKFWDH2Ne/syEJ7SW/bUz2gq0=;
        b=2zEz8tacPRaS5Fn2UiSAMnhDTFcW2+ZbLb7WINiF7ALSH92BfRroPqUz3o+x8UD4CK
         /5tn7RILD2cbIiyvnVU5ybboIQr69mnw8G5M4ha/beGO2874wGjFcdU3h/k+Rl9cvYRa
         8/fnSurySvYOSDIRmx/jV5pb1GOHUQ6iuzEVec2vEcp2V2TZsuwdrV0UDyT4wWRTa/If
         oeJiN4UEjXah18M7kTivlQcfRz+Vxa52sEK9V+gp9IrNzv/mop+zGnm7MNtaM49EdF9h
         rSbVZxMI3scIZCC5EOaGW+wpvXxt2O8qbLSTKfYtOhWRFLXsL50Yq4whl+MUQ5SVHrnQ
         ysDQ==
X-Forwarded-Encrypted: i=1; AL+hErFCIYGzO+ZGJD85i7bfWLSLfDE8lri9p/wZ7BWz77MDtYlWWiQGDje90lj7jcab3D8NjU+A1TSwzmLRngVi@vger.kernel.org
X-Gm-Message-State: AB4q+uFa46oWoZ5Cw6K2VJr1aX46W1vb8PBXDrp68MJfS1qZcuDk8fSW
	A3ThthHDtppuqdQ7L3QXHGe9v0BQ6U+U0ERvYXk1ju3Bd5fImmXXkzbxpG2Nywz/twmdxabK1YE
	Vc8S++Qm8/MAQmcFhrI/b5VowoSQXR52zCt59b+A4SR+qQsJ55ZOW5gRyomHbpMxUu3JA
X-Gm-Gg: AZFdTZcRuGfD828QMp3cNasPikyeJY9RnBxBs7buXMHj+IPoXVh3i9AlazFBIIosy+t
	hA/fjlAXWFI5iGYUY60MsRr0ECZ1A8xcGB1GUyl+hs0y3Gs8cypGZ5wUbC4AgNKdsCKPHMzGSlv
	nKHNvo5A6y9PQJZTK9eA90pYGvQ28YhP5O+OWM6XYFEduafr16JAeYJyRdei7sU896kQRzUsqQi
	pd+s3nayWRUj7BLLKeOphn9qDzaziDUTeUBp/MHcJL26Em2afYO7/ldFSp1rsWNymRuGKFmLl1X
	d86HD0XsH98KfyuUuGPombEnROLpvEiIWvCVla7AJ1u3OLM+SVTDVOrU+buk2HNMAOz8zuADfqZ
	1wEOLBptOtKcbka34khK1cFP7YFldMtC5meGLJA2qEWSfHEp3HLwuWDmij9iKQS1eNdcbUz+B+y
	igb1lQ/w==
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id 71dfb90a1353d-5f1d8879808mr1866501e0c.2.1797861833682;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
X-Received: by 2002:a05:6122:490d:b0:5f1:c90c:6d08 with SMTP id 71dfb90a1353d-5f1d8879808mr1866463e0c.2.1797861833067;
        Mon, 21 Dec 2026 06:03:53 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm171842066b.29.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:29 +0100
Subject: [PATCH v3 4/9] drm/msm/hdmi: Split PHY init from power up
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5774;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=h/Qzod2oISo3eMFyUEVjUWuSk5Bal2UK1RQct++sfC0=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHApWehI2pxIowDLcM6wYHqBTqMLWOeCUAlJ
 cl1J62aPxiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxwAAKCRDBN2bmhouD
 1xp3EACEDAcWQP9PlpUemeF7XZdniRx2srT2AuOi4qY/Ij6cKGH3FdPbbvZPTgT7rzau8iG7TBf
 GF/07YIsDTsGyuckdv/Tt55PypmsTUqJFPUHAGZ1Ll632xZM0nX+UhlctqMIjTPEstCDiu6DPgh
 SqdHmNyQEgUQK8yH6a25r4cli+U0ocMtUD43NnuBFlGHRyHNNGdFHC3NPN//api+MBWLUs1OWCt
 7nlXMF6Ub/mmW8ETxr+kp2OSEBWmWKqkCZMs/LzWOEanfVvQgkmA9Szg/wZ2a9JqKnVnrTQ9+FB
 JEa8xu8NRYz4jdEKKCDlERt72igDBQLVsv2rdkhAKhBYx1Mwf3MLlRF2/OVunIq5lHMkxuDX4A5
 9KnhGKMerTGY90oy+HquhooPEIL3vwWzKEwdFEnrOxFnUfHgq5LE2oJLBZhkx5wRpxuvoEyJHEI
 8l/vlgW2Ju8OJUj31jhyIg7aBFaInW0CTkm2j3sWCB9BVJIwAU9spUJO7jUQBtEpDhPfU1TNEvt
 rew297HUk+alp0KMvUrkTeAlWmZGbKwDLcHOo9gjQRRqm5nnsc6Nvn2tRhupzQ8OxDeeSJ9DE8p
 G3zTxiBJzOKJ8F1t/uCDsBqyxVW5OJq3BWAci444WYCQusY4uCAXlQGjj17x9XGkUO94fgtCxss
 ASBARMD3waTgJ1w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: ZYt0cT99ivqQ5iyXsbu16y5HIXF7_5HR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX9mdIxTLr3V7g
 thrBJHKbAsRaUrv4M50l/T4Dlo4Z3dZfvSOPGNYSM5wBdgoO0+mTPfTU1suSW/7nRJoBvk9tGPq
 gZZ25GrRIE9ZRtw46hQImKo390czwbc=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2931ca cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=05d6VaHTnKNHruZ_zX4A:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: ZYt0cT99ivqQ5iyXsbu16y5HIXF7_5HR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX5m8FUdhZA7cz
 m/Wafr+p8NcUdOk2WPnZ9v1TIU6kiZ9bRsMpy0EWDJqvT35Mjesvxk5tZFJEt/IHvcRIAuclfWY
 nv4UKgnWHgEXbA9FfqyGLYpqxVMuqvE49w/xYjGdaO2h7IrmxKHtZnWE19o9zvqwp3w7B8pJ+pN
 ZIZOuVAoVnhdIdWwULUhXdRZMCw9f8r5z3u7HmTode5N53Q+JyjInVV1yOQaycGYo5o3uou7Kja
 JKAYTcLm8D93xh1gN/TQwurkowdpvulDo/mD1B1VIhpEbDzwl5DK5JI8ROiLqqDmAeYDR60O4F5
 UYwj2CuSLsMWgcKOAfyNiUbD2i9WtcoXpIf9FvKxdqsi6mKx7M765j2B5cj6WA1BESf50pgXDZP
 qe4wb1qQobjm/xkH3stVLYr/v/W6yVAvyVVbtlV4OwJJOUJmGEIyEWyl65/oBM2EJeVJjiKBN3B
 mD0XConJa6ZOe6xiEwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

Future Eliza SoC HDMI PHY and HDMI block require certain clock
operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
since SM8750.

Rework and split the HDMI msm_hdmi_power_on() into smaller steps:

1. Leave untouched logic related to runtime PM (power on the domain).
   This is done only once, guarded by "if (hdmi->power_on) {" condition,

2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
   PHY with new msm_hdmi_phy_init() as it was previously powered down.
   Currently no-op for all the PHYs,

3. Similarly, for every enable prepare and set rate of HDMI pixclock
   (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
   later and should happen after the HDMI PHY is initialized (point 2
   above).

Commit should have no practical impact on existing devices.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/hdmi/hdmi.h        |  4 ++++
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 43 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c    | 16 +++++++++++++
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.h b/drivers/gpu/drm/msm/hdmi/hdmi.h
index 436d4f9fe346..306b988bca72 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi.h
+++ b/drivers/gpu/drm/msm/hdmi/hdmi.h
@@ -151,6 +151,8 @@ enum hdmi_phy_type {
 
 struct hdmi_phy_cfg {
 	enum hdmi_phy_type type;
+	void (*init)(struct hdmi_phy *phy, unsigned long pixclock);
+	void (*deinit)(struct hdmi_phy *phy);
 	void (*powerup)(struct hdmi_phy *phy, unsigned long pixclock);
 	void (*powerdown)(struct hdmi_phy *phy);
 	const char * const *reg_names;
@@ -186,6 +188,8 @@ static inline u32 hdmi_phy_read(struct hdmi_phy *phy, u32 reg)
 
 int msm_hdmi_phy_resource_enable(struct hdmi_phy *phy);
 void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy);
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock);
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy);
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock);
 void msm_hdmi_phy_powerdown(struct hdmi_phy *phy);
 void __init msm_hdmi_phy_driver_register(void);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
index 49587927e8a5..b5f31c9744c2 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ -14,16 +14,20 @@
 #include "hdmi.h"
 
 static int msm_hdmi_power_on(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
+	return pm_runtime_resume_and_get(&hdmi->pdev->dev);
+}
+
+static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
 {
 	struct drm_device *dev = bridge->dev;
 	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
 	struct hdmi *hdmi = hdmi_bridge->hdmi;
 	int ret;
 
-	ret = pm_runtime_resume_and_get(&hdmi->pdev->dev);
-	if (ret)
-		return ret;
-
 	if (hdmi->extp_clk) {
 		DBG("pixclock: %lu", hdmi->pixclock);
 		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
@@ -33,7 +37,6 @@ static int msm_hdmi_power_on(struct drm_bridge *bridge)
 		ret = clk_prepare_enable(hdmi->extp_clk);
 		if (ret) {
 			DRM_DEV_ERROR(dev->dev, "failed to enable extp clk: %d\n", ret);
-			pm_runtime_put(&hdmi->pdev->dev);
 			return ret;
 		}
 	}
@@ -51,10 +54,16 @@ static void power_off(struct drm_bridge *bridge)
 	 */
 	mdelay(16 + 4);
 
+	pm_runtime_put(&hdmi->pdev->dev);
+}
+
+static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
+{
+	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
+	struct hdmi *hdmi = hdmi_bridge->hdmi;
+
 	if (hdmi->extp_clk)
 		clk_disable_unprepare(hdmi->extp_clk);
-
-	pm_runtime_put(&hdmi->pdev->dev);
 }
 
 #define AVI_IFRAME_LINE_NUMBER 1
@@ -303,6 +312,20 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
 				msm_hdmi_phy_resource_disable(phy);
 				return;
 			}
+
+			msm_hdmi_phy_init(phy, hdmi->pixclock);
+			/*
+			 * Re-parent clocks and set rates once phy is properly
+			 * initialized.  OTOH, TX DATA on the phy should not be
+			 * enabled before clocks are configured.
+			 */
+			if (msm_hdmi_clk_prepare(bridge)) {
+				msm_hdmi_phy_deinit(phy);
+				pm_runtime_put(&hdmi->pdev->dev);
+				msm_hdmi_phy_resource_disable(phy);
+				return;
+			}
+
 			hdmi->power_on = true;
 		}
 	}
@@ -336,9 +359,11 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	mutex_lock(&hdmi->state_mutex);
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-
 	if (hdmi->power_on) {
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		hdmi->power_on = false;
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
index c805724dfda7..9a91151d7e4e 100644
--- a/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_phy.c
@@ -104,6 +104,22 @@ void msm_hdmi_phy_resource_disable(struct hdmi_phy *phy)
 	pm_runtime_put_sync(dev);
 }
 
+void msm_hdmi_phy_init(struct hdmi_phy *phy, unsigned long pixclock)
+{
+	if (!phy || !phy->cfg->init)
+		return;
+
+	phy->cfg->init(phy, pixclock);
+}
+
+void msm_hdmi_phy_deinit(struct hdmi_phy *phy)
+{
+	if (!phy || !phy->cfg->deinit)
+		return;
+
+	phy->cfg->deinit(phy);
+}
+
 void msm_hdmi_phy_powerup(struct hdmi_phy *phy, unsigned long pixclock)
 {
 	if (!phy || !phy->cfg->powerup)

-- 
2.53.0

