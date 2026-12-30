Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611196;
	b=RdEDmtr9ETUkaLOuiLHpUztYZPgOepphxRjj8qIrbaa8x7QuYHgCFpFmmvq/r9ssGH8i
	 +cmzIVZgOKtahbIpkBo9zGr936X9Vy8DQJ2yMDOSGr+GTNjQ4TE4hs6I3twswuK1/IFCY
	 Aem4DoOpvNcuvQlIiX7y50E+g7NoGosJIaV+Y0GEbTt1dBC15cznJHTizdRUXWaOC9q2R
	 MB4jcI8W+R2pmC8uUkvWkNYRqXIMgowZnAJCaaR5W7CDgtBvKxUISawkpAsa76ojbOBBs
	 sZMBut4gJRS8MMQWdLVMB3CrOwgvXVbTRbZXK+LbTzkkTw3cSQNIIIKNgOR+/n9d9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
	b=4Wb5VcSD/HvsUQKQq69L+Z10IlcbyuzUFrhpkLvp3Xh7NlwhGxA1k/ukXuTyJzvYW7RA
	 1Wfzh9U1ZHA6fBPymM7g6fR1bj/Ldk4JryHz2tuW3Kl/yXmlqyRvBeFRJ27hP2BVhuOXL
	 ILpyLpRikr1z230/Sg+yuG/YLQMvw1UNYqUe7xdmgmgBUvGebyxJ4UmLH5bNVNyLWn4Yi
	 iw8aURVK7/zI3IDAB0HrqrgR0ye79JCNYi1r5+WWf2W3toERz1Huy4xremforcGdCj2CE
	 xiMQwe3h00L2lBXfdKNg64wPyejLhqHkT69KcgLbA25JOgV/H2pOFjYWzZN1HKLrPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BEB606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BEB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3qYBW1+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbCxo1366558
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
	6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
	hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
	e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
	tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
	0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
	F8tllw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89j8pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bce91d3800so496236a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611194; x=1799215994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=M3qYBW1+e6LVQPuqvDUHbN0ECsUweO0G9bcYO92uys9uTLPzc8TvE/p/aj7LdzWS9N
         VANOw4zoPYljSASfUwDt7bzf4BMjTfPn4Q0sk0GsPIyUNazmULiVG2+KyqpcbmgprSn1
         rCFduaGLOLbuaF+cV6L0vqSebkQHO312e/WWfrV28ku72A5Ko9owKNL8d3mcz8pN067p
         zgTCk5bdGjpieTTy2nh26QvqFnaKjJKaLCRe3JACgLC/6J21KLpVLLTpjUb5JRxG1p+6
         +krHp/1fIIJddKUbmQCK7Ak7uJ+vYu6krwz84ipmq138ZVLYPboaI8bZL83VLQkp0SCy
         MVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611194; x=1799215994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
        b=M0p7XNEpiNdRV7aHqGnGq5HvZK3tSUsORaZAEtBSMrMMOZMrvQKDrG2akwiQ+5Uxww
         b+N8CF8dsVzLbAgYocY1Ht3Mr2yhSgt6v9lWJsyrwQbrP6OS/itX1+M6GJ9MH3gTZkG4
         PHt2hxFZVv8UsMzWVb5UBk3LFtOVVZaAiriNazHCjkJmDNkY9VPhWQH7KZLhb8A+5AMA
         G4l6egh7kNO6iC+z41u/IrjY4dSNyW+h3V/+Hb5n79ehZJxUd4rl7ifYWoEjcHJ6WcAL
         3WzZvDpAeQa8+g/4tsT78cs9vBAV45ftJYt2kMINt2t4tsHfLyC6+Qnn1b2SQkZSPlFm
         xmRg==
X-Forwarded-Encrypted: i=1; AL+hErGYCHi5cCdqT7F9Rh5NG3Y6hTxm6pjEyiXWpD3Lqu9zVis+o33hEW3cHaXPirZKeXi+XpixNpAU9yLCLQyM@vger.kernel.org
X-Gm-Message-State: AB4q+uFhBezF4FmKJr1bY9SD4pYPARsNYCXoK+wVju2pk1PWqjtZjVub
	OqPG4cahyCyWfE+PrgTnoMtBYArKMh6JV3aqNhsEj1Vg/vdmDPuutnURHUHKRcNiqiEBTfX97oJ
	gAjGZHsaEWhVeG3576XLNSZlMltLhxQH+rKl3rLMwEjqnXbs8VbHyp3khLcUQLp+d0yiq
X-Gm-Gg: AZFdTZeZ4gYHsRECL5so2gSoA436eP5qhy4367/se4DvE6Swcv1FEjLmRvl7MljvM+W
	K0arolVV3JHm5mZsQLOSygLv/drLItEupkXlJtAy8ZFeGDSkQmS2WKyUtNtpBE9GsWYM86Vfb2c
	E+dTBaeddiok4aUxzZ2LRy+ZgBRXv/PdnNBclk1uUnG39jCHrm6MSBrmp8Yd5rjBJF+mfpGNozP
	5PN5p9cdzwV7R61aHqkV1qUapZrnOvMjdOMFqYqem+CEasigYp/riTi+7QqBlhk+lWw6wRA4Co5
	tRNJ0XXSkj8AQhOmWPMSVYupuB+Z3/sh9r4R2jzc4toIP2I9HvWxRmkxwRhRG8LxZEMYCXbBMZ8
	KAa73BqWj/pGgNXqhy96XXAJP3+B3SllsChbLB8swQj7nV5iZ72X6U5Efc5HhiYn8m9ZRkEMZEu
	Ak1pspXj20SfgetKyyCqU=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075159a91.59.1798611194303;
        Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781;
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7kxCGSdUZadU
 brLcQt6FqgrndcJhKKRPm3jhOeVk/ttIouphB0Fb5N/p12hnQfcpx5YlQkyYAvhPeer1QQyikF5
 imtdzvPc5aRy8kPzZzqNmDIrvMfX0L3pgtYqnitT/euZ4Rl2MrD7kTq6AzlrmvOxLmUR8xoa97Y
 OOBLlNPrVut54rQPJtgsSoMqBSocKwUTcoW9HKgyzp/RqJn5aajkZ0je99IibYJ2LYWAc32LExT
 Sn4M1kJYlPUl3mXhXIG87D2aVmvdWFUwAjDRh3ljnRi3qhKVZ440Ru1iRKqOZNp2BhC6Pad95Ia
 CWeQ4rro/tq7MxgGhosT65HDRfHD7BT6vTFWDMa4UK2K5zoErh4FstXfrNqhMVwFkU7NtZNgB5u
 DantEmarQ/aztQn403ljQhgQymKJVlxgFSiKWhLSGlQJRQFHv7gWuxxF7dWa9t9oEu/dl0JpiFl
 LPlIWVXw/YOD5X1mixw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX1MF2GeOJQnpz
 LWEvzS+WqBHu9xdSoHNb5NJADtg7t3EpgjK47IjBG5run1NtPibY2/P6rICZnxmtxyhVat0X3IZ
 QLtlSdPaKPDW9Ehf3u6YN4bulYd24Qk=
X-Proofpoint-GUID: 6VI0HqQaMIUHsVb0WfICm5eU3fHBKgz2
X-Proofpoint-ORIG-GUID: 6VI0HqQaMIUHsVb0WfICm5eU3fHBKgz2
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b34a0fb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

