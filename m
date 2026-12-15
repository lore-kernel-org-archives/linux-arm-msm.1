Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330322;
	b=C21x20Py4q+JQHtM1azmWY+SXzPrPMX38Cw3QKn30uGOSXhdiWvquvFCjbEck5LwjjX5
	 0MnP9U3A8uL3ekPkdnyHXnSGbEk2YtbENRworV/yKZUm8EBc4tS2VmZMgcpaLio/5of/r
	 bpEI1K63h29mFdu4vl6DVA4Uti8ICDLcd0W5OWx5dhuqDRQR16s75+JvXgIW909wAiqpB
	 jU3V7mkzf764LZp19eCim/n424fesBL1TSX7NVK0OZI5uZ1VdkE6RtCBqLfckKMfZrrVP
	 bDFoGOc9lwUj/xMsbM+/ZnTA98kHGEypGCTkhaY+hFy9pM5En9FJql5JKBeoneHPptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=;
	b=tJN6LoZ7+aCqTZJj8FUtkFDYwz48kilMx09eEtBycZL0/2jw611xkTHbTjBTkVHuoU/b
	 XYRpy7v/BbUFSZnwrVWsdKzdj6mEbrCp/DW2uDvCvrrQNLxuGsBx7Lq2saZUQj3kBmQl5
	 PzmDkvr7TnWQ5LF77HfBAExZiKM2fU5BFZg6lfXzgldOAX18/zAfGRzvLstr25n70zvZZ
	 9ysPHKokltssmJKKjpHXwkK7CsA+0Ciq4WaT9r4zq6FeBuKtmRkQ66awy3pT1nR9k1DVX
	 oF5LOYtJFy1ZSeYeAOXvGjZxaPmWRqjPOxO6B6kKCKdJxzVG+8XcH2itg2Wsuc+uoLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CqM0KQKl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQIlX6+z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB84A60A381C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB84A60A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CqM0KQKl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQIlX6+z
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA2b611465256
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=; b=CqM0KQKl+yv087Ro
	twpJF64SaipZ/mpdETygrkesJhzw7UOVBLLbpjesxiNTu7h9zImXeiEiljzKdok7
	iaBdsYWtBY26LlC8xFJFqfWrhLCeJXvOqFYzAz6Mx03ipupvjkaAD4MMpPpDh5pW
	2ppirmcrE3UhNmtbqaakuQromkdl++QTP+SzR8s1/fDBrSD1FX8nolr4e1DzHw7N
	amq5dP28HfQeJWU3bdcTMwQ7MEvp2LfDGGI9J2PZ9pE4bB7VF0WtFmTKI9VV2MfS
	7bMzAYmCRu994AeNEh5eLT5T6N/GmbHwH2bKXu3LPz0PO7SiV5IB6PeE3E/Qmje+
	aOZq8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41bca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac9b7e31so6801511cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330320; x=1797935120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=;
        b=iQIlX6+zCt+jT09Vq0ufLFrMYCZfX5rIg035jb4ERo6aPTuH+iFiSCtAUNJqOJSoR7
         G2Fpgyhu5j6890tpe9QKJUkCiu0KCuvqePXjsATJUtUszYaRu1jBa1SJr48+gJg9oHGW
         hh8wfcM+R+YnF+QY2GvPdCswwcnuBJiJfxndHWNc33Z1ERfHJFhddk44ioMb8NWMiWkg
         gkZ0hbtduYiPllZIQOMUpG1gGtkSgRO+p1HRy+KIfw6oALQZtS9na7szd8Hrn9sZ669T
         ub+piA27H1eO6SuVCc3UbPn+zhWQgZxzitvMSoaNIkgDTjS+7G8XaTj+pwgV8MXciWg1
         D/cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330320; x=1797935120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=;
        b=1yKPXkX5uO+vtTxY/GRmiOGIh40FM+4cR9p+hWbKnngYbWXPbpuIfwmIfr72OysOVw
         WHfoZxkwwj4kckZFWPndA0xFSLBrXNCwCNy7mgRjXHUcZufgsajvaNsFhFvxhgxW3G2g
         CUvVAZ3e+s9o0EBJt9g0VQyDD7Y8GBFAHQG8yXLXLtaYxoREtUUCW4C2vZ63TNnBpeL/
         pZTo458eYRux5lIrSs8Sdkm9/0aDbwEEUnd2kwt5sYpEWCQDXR8w7dUTxLBBmWkG7Ohl
         0jh6G37U89AHgzOOjS0rMYmGM1cfu3IvvyqcRGjW00hlYP/jRRSc4mtDDkg5N4ytLoix
         2XBQ==
X-Forwarded-Encrypted: i=1; AL+hErERStaVPwipsrgXge3PVnPXdGfFHLDzkLxOVqsgQhK4C6I5+wiX7trCvAzFdU14L5zJIr4IT/t7zLknlJFc@vger.kernel.org
X-Gm-Message-State: APuU4Z/GO73Ty5A4p7XlfbsYKZKqO3SbBh08uGhAa9pwxgjQRVdoDtsa
	p+tcHQFFcot+o5+h0/h7bhXMRpXFtKNKpLECVy7KmqnkkR8G4uK49JqnXGhogxDmoxroHYE9GfI
	WW08ZD0SPvap1YBRXa+eNUNzsl3b2pXKh69rzmc5zMrpzqoCxO9yhQDwIASguujcyfLYd
X-Gm-Gg: AZFdTZfgQAiimtX91zoCXq9Qs6J55T7xxzoMvWRAdI21J5VCq6WDVK5XuHj3C2E0sdt
	ekJ2G1G150HaWO3jytoE6AwH2TBHbHmrfIFkWlA+0mY6mhbaFHUCoXu+V1wtIOat19GHnUnvGnO
	2z+V9ws3yCadHwtG5zF4sAO8oqRLBhf4MoQrtlIFnhYJOgV4XFGPtCZANNAjCHmpOsdX8WZUhF4
	XBBqcY4Kl/pPs+RT1oKgynJ2drJdoC/bi/Q5FBlDtpyUekxQoM8J/+rwPhoZKSvdh0XAypgAXlI
	tc5gluHtFPNXOswnt9dBWgvdlMk3N7avlDdNTuVBEsDJxSYc71QkgmvTvkL7MH0tAHU8x55Ykxx
	hAK3XkddJyd8lRPjxx/2LF/L7QasWgA5O4FXgqRrmfcsw8hDoK8ZiK6EVGG1Fe+RiYfAhcw3wIw
	3zbiHvSxcIcvUy/RXK/iwZLIteFS2OuRBEdJMrOh5c6CII+BOna0jjQk3PnBwfRdzGPddfHEVIJ
	xmVWsXDCKc/jtkaSBSJ1N+BqtbuW43W+S3QH3E=
X-Received: by 2002:ac8:5e53:0:b0:560:2b42:6530 with SMTP id d75a77b69052e-5602fdffb0fmr31950291cf.21.1797330319688;
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
X-Received: by 2002:ac8:5e53:0:b0:560:2b42:6530 with SMTP id d75a77b69052e-5602fdffb0fmr31949891cf.21.1797330319083;
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:02 +0100
Subject: [PATCH v5 11/15] media: qcom: camss: vfe-gen3: Report the address
 of the current frame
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
Message-Id: <20261215-camss-hw-ts-v5-11-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211590 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=AFpWEeHPgrG9LB-NEt4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: YMIU-v3PqvguwKFKNVmZl_UBtlZfalDU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX5QAoR2DQMruv
 3+zndLHQaNXxMkb5blbvr4qhL2zIY9sj0I6O74peIq9zVodYkVdiHZ6r7P/yeESR0DBo0+OqQqV
 87TfR0q5sij45uTNsPPQ9SAIKY4clxfZO0SjDlIbbakIqi/nMxMSOkxvNgFq83MhWHJxj37u85P
 F6IpNrSOKHcug/Z4GBt0IMmDIyryPFcJipFjcekrVUwgKkhf2zLl+GBY2wlgfRHsZ5et6FX+TpV
 8qj3QMADR6ifZTSKowCNwQ7lcW3a6//IOBaz8BHan4uZqOg75Wn9U/DuozveBzEC0s/gQSZ1hGN
 a17aJHqw+dWt53EJeIzcFIVmWnJi1v6my0ykZ/d4ol+MnoTTIZ44Rk74L3zxPA4WKLYWD4wv+0C
 43NXAEH5IGWC8DzNgGHjviAjN1VrBCe3VSZKMX94jAfWPRNhfgxK6OsD1h7YEmGsjaZjI0jL1bU
 6z7eD9+tbSna3Spfnlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXzxfXqCM99N0i
 bcqCugf753EG3YaFwHoAwFZtLQ+l9G3g1AOjZN7WmqGvA0tfgOSsg8IEzF3l+fG/AliE7ixZ7yG
 U7PhWJuE8WFZbluJLRryDK2EqF4sgNE=
X-Proofpoint-GUID: YMIU-v3PqvguwKFKNVmZl_UBtlZfalDU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

Titan gen3 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

Extract the shift the write master expects on an address while here, so
the readback can undo it.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -70,6 +70,16 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
 
+/*
+ * What the write master reports about the addresses it is using:
+ * 0: Start of the frame it finished last, written at buf done
+ * 1: Same for the frame header
+ * 2: How many addresses are still queued up in hardware
+ * 3: Start of the frame it is writing, written when that frame starts
+ */
+#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME		3
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* How the write master wants a buffer address presented to it */
+static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
+{
+	return IS_VFE_690(vfe) ? addr : addr >> 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
 	wm = RDI_WM(wm);
 
-	if (IS_VFE_690(vfe))
-		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
-	else
-		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
 
 	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
 		wm, addr);
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u32 addr;
+
+	wm = RDI_WM(wm);
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
+	return IS_VFE_690(vfe) ? addr : addr << 8;
+}
+
 static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
 {
 	int port_id = line_id;
@@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

