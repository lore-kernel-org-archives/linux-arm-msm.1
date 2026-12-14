Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262993;
	b=Wwj8UbQ3yY5avzrBKfEgDXLp5p787z7YhOknj/PldCjj1zFyP/uYg3piHR5KmF+LyGoW
	 E5k94XtuHUO5f5YqSC1bweQw+EXMlneInRnK6491CT5zY494PXQ51+92BRD64TkQjxPVi
	 McXa56Yze9dUQYsIvsEWjKGPVH3mlvQOlLwIMrO8+TeG3cEVqvMGehVSPEo3RYXd58yfS
	 zXRUCX97cOz+d5v9+Txq2sbEN2zets5I6yInj4oNXmwlLsxrbfiyXe8nFwy6JnXIUHiQm
	 rK433g+I/BUsb5fTn2EZi7Cc8HE2bwGIu0kjLZIYl62zbyJN9RKldv4p31Q2WuzobWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mJrfK1KxOGUjo7Qr++HA2IXmQ4DN9YE0l5B0+9Bz3yM=;
	b=jVrcUUfzKqa8ath8w5hWXZ9NXw0amxhwYqpavOHkYE42urinzavzVXHK4ijMqPCuUJLg
	 kjjNBpi3b/l6SS613GjKuD+jJj5QX7972yVDhBeWhu6gHHGF2cY9OggpWMWKVGmSiL/Ta
	 KWsNGVcs2pRoBd/4PMDnpQPz6j/oveTb6Wp4mY4365JUhlP+ZKkwrIZk+ybbKou338bOs
	 Ar2veGGucZg4tVJiSjySpXdRoP1uD4PpRDvvWxFFvLhcFw59GSUgy2I/z6YJYWAMuytPc
	 wrL4D7KP9AAyTGFscPAprhXPrJtCSq1+cbc5T9yJH75ZicONy7sN8/asTEhnxQrA0YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnw7ByG0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RioUhcMQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85F3606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnw7ByG0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RioUhcMQ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtG03637061
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mJrfK1KxOGUjo7Qr++HA2I
	XmQ4DN9YE0l5B0+9Bz3yM=; b=Wnw7ByG02lAIunnZ1c5XBdGZoZX1yG/Lk88ueA
	oIVKaTGPykeWBMRSdlb0GJVjPtEgeIurQNrgVgRwd9C+OpmQdt6RqmsOJiW6qyOj
	xjQ/8SjSu9DZSYylEaXMgRmh5g80LUwXvU+qQYtWoHGaK9gAr+0jsNop0Csrsg1n
	YTU9T480gJpskXu5jXIMHE57UPG3e2jq+r4wwni4RJf0c1o+gWhCpYnQXnfVZzy2
	UhZjwj3CTOF2Gau3laAKNzRPAJmYr1A9rKrHq8XBNc+g2ETcTVUo4KANPH/05lrZ
	az1mfzoah4U2p6wZEjvc9ubPpgjvKlkhrQ/G63xX4CIdu4vA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99jst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:43:12 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so2742721cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262991; x=1797867791; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mJrfK1KxOGUjo7Qr++HA2IXmQ4DN9YE0l5B0+9Bz3yM=;
        b=RioUhcMQBoQKYDJy7fTuAKoOdUqPY5M827bDO3NqyM8BMmvg/rD2AW8SqNahnRgwsL
         MO5aYT0dD+B8+Q1IM+Pas5ZbjXAGeYafzfZhFXJiGG98MxZSNEzPUvHF7YMiX1Uv+32O
         hcKJ534aQkJQ/4xTBRMJ+LErVa1tr/fccHhcAi7xe1L8+l/Bc8fYTAeC9Uk3snwm0jd9
         X+TO11Yd8BRoBHwfM87H8s55rnEAm8Wlfe4bhWcx/QzQFZJeuUDELpLshR3zuhKpIxg/
         uM2SlMxsOZvgAL/Avac2xc+MxnXkAn3qlStCFptpjcB0MLt5EEfdH3LuRC8eFow9hjWW
         srUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262991; x=1797867791;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mJrfK1KxOGUjo7Qr++HA2IXmQ4DN9YE0l5B0+9Bz3yM=;
        b=sr7ZbVQRM3E1K2euO8mCRl6lvcyhzhfZXi9UhLhfBnuEB80ZCkZI5M/k8RhVpuh/CF
         S0bsMtPXQd0camqwi/7kkS/rmzJIiGa5HlgIvworar9IaFkc1xIES5Y5VQzw4Do99+ga
         qcIReY96mTJMx1MYB1DtNFoo1keqRFLoyQn1R5W3H95IGUrxFCFBpXECLryJHyZznNoo
         M7vi/H7CJJMbDDXApEEKjdzlXCYNXIfLoQZyyKpEySo0wORCTzuP0kP6lXUjrpYwzHFh
         sIWdPv74hlSkx9cRdSF/1lyKHoqYXWD41rAkkKA1eZE88Bi0NpZN78urGYnUu6TiQLUz
         Iq9w==
X-Gm-Message-State: APuU4Z86MS4WMgNluFlbec9N9xr/mu0L/PJsxAFwY7VaZS7IW/Ma4xnm
	KXZyrs2j74gcx1bhJVymaoJJtKYDN2T7wIgK39hysGaQfdMBb0MZysIeG5G/NuJzmJ5wAe2820H
	K3W26LXwcPm7OW3UV8cmQL6DbW0ykyn1UZaKT0PR34dM2kEsDdSm8y7K9h6IKiKBsI/LG
X-Gm-Gg: AZFdTZdzNQmHCKE2WmweKfmtUvqMVMCI2sJQUYp3kSYIuee42Se+R/2YlOaEMm7OJJ0
	nHGzjhqLoCjwIeDbBZYwmjXl7zy65V0/ixqZZssKkmI1+Ep/WmijhAIyVgP5XzevzrIKk/MCUtI
	s63HqxM43OM0S+xNN/r2q4740Yk5BDvnp/Dci6J/dE7m3qRnQcY/MzPeVRVepOKL+xCJD6ocsJ1
	OwJJZT/36YJqEAs2fadMfg/6nZ2Kg1NanaJINnkurQLhXce7FJ44L7Sp+SMB+CHz8J3mTLNWBQ4
	9a/WioPAvo5MfMjZXKa8hthM7yFwRGy/+bBl0oqxEgELyxqQoV3W+Xzo6KPDPqIWORzM+Edz2Y0
	/cvnIbRlL37fHIvJDP0n24crrF/GmZCzLwM+5TCEB4noQs2q15Y+JIygkFdQqxNiRA5dguS5nRh
	A88sejeGoXph65YQDW2D5fB3tG7U9HVdaDOotrShS0hFxdO6fUu8RP1c/53dsElbd6X1LaFZUQZ
	A==
X-Received: by 2002:a05:622a:1a97:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5602c1b2704mr7266281cf.31.1797262990694;
        Mon, 14 Dec 2026 07:43:10 -0800 (PST)
X-Received: by 2002:a05:622a:1a97:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5602c1b2704mr7265731cf.31.1797262990178;
        Mon, 14 Dec 2026 07:43:10 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm6665155e9.12.2026.12.14.07.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:43:08 +0100
Subject: [PATCH] soc: qcom: pd-mapper: add support for Seca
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
Message-Id: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIsOIGsC/x3MPQqAMAxA4atIZgMm/iBeRRxqGzWDtbQgQvHuF
 sdveC9DkqiSYKoyRLk16eULqK7AHsbvguqKgRseiKnDJNZgcHiaECQi09a3llyz8gglClE2ff7
 hvLzvB5Jz1GBgAAAA
X-Change-ID: 20261214-seca-pd-mapper-21f53c1d0b28
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2164;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=dceWPzGFm02uwmxsh42KzZn07Gv1vsT2d/D22xbQ5AU=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6MwJsx/919Z0G6Buv3R7BRPLdTIcdPNXcrm
 X9mSEmwKiSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOjAAKCRAFnS7L/zaE
 wwDlD/4o2Wpi+QQwc6XCdywCmz+w+wvrRXYJaODgHtmMjdm7giixq44WLzTYx1JNliAqwiSRdao
 sSl5Tx5id48z3InmdqxVIDY10xnvKMe+QXa8PHK72NL68uUxiGUu2eKkiZTpHYy3PSdHTTg2Ks5
 da+hChN65qXLijrklBfDISMYESVMREY1H14h3Q7EQG9KW+bvioCuPxMF/vij7kkgUxMV0RFC1vg
 2sKk9mra8Yxz9oVRXcaveIJsuYuqkCB57TQIFPMoUDcle8SLoSYLr2E1V4nHJMbm/EysyxY/lHm
 Az9t3PDJUQa//TKRD3NWkZvOvtN64pW6jRgX0zTC0Xctv5mQK4XKvJshrwDLGde9AxFvel365cf
 S1YfGg8C+R5iKtz1t8Ok6vT5BvHklDwyNoWtzQURgrxnYEPncqpA7hlbocUYzfCTnGGZD4xtyUc
 SOrNdDOuOG3nyUldTq5xOZC/82yeZHBXk0XW6fbFFjI/IJoxIm1nnCOL7Q75YgAoT968KigRNjc
 pBwHGj5kTIBesNdZT+Lyj7FjWNuigtUyn6RpuXstNjMPoCI8bXDUdHeFMkUvoAo0DF0WKA6wv0Z
 rCrDMJBTJzDgCin3DDgLc6uDuRYNirDRfP7YeI9+zAPbTvE95Fm9lv1f9tkyfvEfS6DPejrtdxZ
 /Cjc29g9/hczaBQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b200e90 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=5ede0ENAALofko4pgEcA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: i9BtbWdIYWYtvSn6j2UHvrjV_SRUkRk3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX7tCeiKgIrIrZ
 5UhvvoXRQFnIrXXH9poVvi5Lmqz2qL1ihwZ/hdzbcb6bGlot6iP6Y/ltUFeycyA6p6lgeyLXxpK
 ZtQDXyar8CV2IWXzXQOel/GY2HXR+JQ4k0rNWb5nR9g6cgV4/u3qSBEUIqyh7gzVbnW4PqAN5PN
 4yOHmpgaCoLXbAMjWsEl6xf5sxjIgRT3Wurf9lLpUundQ24sq5H6Ml0yzKuu4rQ3B+MXIYJ4bGp
 SjszlzlKtKACu0ZzRnLOfm8zYJzFCVWNBqRwhMyazVGj2TanTRTA5sE2vvPh4Qfy1kIt4wnt33R
 egO8NEE0XzwT94xLM406Ou4fSxgY8XRNh7gWgoMeCVT1abwaO1YhL7QGFlkksaBwOnmNWFoNp9o
 0o5nWHujp239uVnzcp2mOJxI+2tYLuOBPOkL+/sTVfYkHZNoE7q2bPvV/PuSd3TZYzhgVo4Oxgf
 2GoBRh87h2ZAZETLurA==
X-Proofpoint-ORIG-GUID: i9BtbWdIYWYtvSn6j2UHvrjV_SRUkRk3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX/wkn3ZIJARvX
 um/e0VJSKLgZfVq5oa7/GSHQ0/7/FPckJ8ZKf6K4Ef8xJTAZuDBjn4OxX9ahyTb3qehV0arhESz
 iKvW0sjpdQQxR3cAUAGiiA1YW1Pg0h8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

List the domains published by the Seca DSP firmware. Unlike on Nord,
the second ADSP also exposes an audio_pd.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
 drivers/soc/qcom/qcom_pd_mapper.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 9e2e7c8cf943516c13cee50202488629c06dc536..5a40a8367e41c0ae4e86c73f22df3a4698e49f39 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -277,6 +277,12 @@ static const struct qcom_pdm_domain_data adsp_root_pd = {
 	.services = { NULL },
 };
 
+static const struct qcom_pdm_domain_data adsp1_audio_pd = {
+	.domain = "msm/adsp1/audio_pd",
+	.instance_id = 123,
+	.services = { NULL },
+};
+
 static const struct qcom_pdm_domain_data adsp1_root_pd = {
 	.domain = "msm/adsp1/root_pd",
 	.instance_id = 123,
@@ -559,6 +565,16 @@ static const struct qcom_pdm_domain_data *sdm845_domains[] = {
 	NULL,
 };
 
+static const struct qcom_pdm_domain_data *seca_domains[] = {
+	&adsp_audio_pd,
+	&adsp_root_pd,
+	&adsp1_audio_pd,
+	&adsp1_root_pd,
+	&cdsp_root_pd,
+	&cdsp1_root_pd,
+	NULL,
+};
+
 static const struct qcom_pdm_domain_data *shikra_domains[] = {
 	&cdsp_root_pd,
 	&mpss_root_pd,
@@ -681,6 +697,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sdm660", .data = sdm660_domains, },
 	{ .compatible = "qcom,sdm670", .data = sdm670_domains, },
 	{ .compatible = "qcom,sdm845", .data = sdm845_domains, },
+	{ .compatible = "qcom,seca", .data = seca_domains, },
 	{ .compatible = "qcom,shikra", .data = shikra_domains, },
 	{ .compatible = "qcom,sm4250", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-pd-mapper-21f53c1d0b28

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

