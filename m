Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330329;
	b=kphzEbsv9G+XPnZF1q7AN+EBviclJJ3T0FuBw1Oeim/I6oQ7ekayS1HqNW+dcwzTPIca
	 a3rkkfMWpuFeF3CH8QTnDozRM4h193XdcCoNxljHuIUjk49dPMQNoedQGMZNaTKdz9mT+
	 XPp43CEgBtt6wSkTDenhmJwN1b2CEze/DpzcmAwMgB2KdSyTPSi5lzphqrEDm9Tdq4Csp
	 PbLX+bdMh8l0eete0ySWPVqf4idP0uQ7rhjlK5LZGecOgtodakSpD7EPVkPjAgI2LnHyg
	 PDtnMjBov+wK4RDwqCGgrxCoDqzF0n1vcOGwkgjPZpOJSdnHcJjg+XndEMfnwt0lpng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
	b=Oa77X2hR5yBXDoc6fvQ4IzlBTnEwZ0Q4x3WB8lOalZvWiah2pThxhX/AczaKHQ7PCsUE
	 JASuCiMW89cFsqxZbz53D/G340eebiE6TT5v8KldE2lWdjNBJutEcyKZdCn00lrMnJ7Lo
	 vdHsEIQuwGfkwLzCrSraFN6AGFi9yaCpPfyyeMT22xZsC5I0P7DM96o6eQbHLn8Lea2wm
	 YBWB73gRc1TSzg0+feAB/HYBCBg40IdzmfVHDbL4ktA1/UFWB5gDhIWnHxI6e9tqnSAP8
	 4IJ6NK7/07mZqTq2S6ggu7hizCZnGyMiSkg4JWsFf1elGdayacxXQeGgHeXuc+ISJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA9XP3Vw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E833P90t;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BDE60A5BD3
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64BDE60A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WA9XP3Vw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E833P90t
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3ekk145789
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=; b=WA9XP3Vwzrg/lmPJ
	KEAmvo3yFp3F9Hyb/Iryrgi+7sylmEHP454IQAqSEAP1/PVNjSh2U5eV3QONh2YT
	AbKrA4wo3d5X/Tz9JTiL88u42fPVHV6Vy5yCD5jkZSuVAmz0ndgqQZFNZguByFlX
	PhPI+SxQLMijQfzeRvqOFrOMWzrVqSTZyCl4IeLnH/RLyqrk64Gp2skMweMNCE3q
	gHqAM6eUQb0anwncr07k/1c4Fyb0GZqZcjWYcABpd1NYmUb52E/ZvsPGnTm1Pf1E
	Alha3EGcwgGTWY7deo1MHyCeUPl+ViGdxdtqwgD8lyzjVJUeweN3EEfHptTcjMxg
	aBXvwQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhb91-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso7878211cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330327; x=1797935127; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
        b=E833P90tkrAOZwqYzDMnKQ6vDij3xlcD7vXntOWpPIV3uHYUWDuCvnyy1Da8ZnzdOT
         q7zFDivcghxYZVYXpdvb7Ep1P24IdMBRxvTg57IKxne9uNWkZ8w2NwVDqhlEhY0lF3wO
         zThGZ0EjEHZPfF+QWviVFfYV+4IV8mAZCUrOV5WIeZC/7RitBAP6PW3aTKL6HmIbLoMS
         MOU1irrGmUyEpb84tzPdZwHr+0uze9wDvWRfLivxt5Qo0Rzv62/hluC8pxQCZWm3bjTe
         LVl51CLLeaxsPYwhTUjboq+sPWH6XT/0GIDxk4QrgMdBKgDHXeyMGT/6mVWjALH+CXWl
         nbxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330327; x=1797935127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOzDbFF9egsvNHWG2V+Uqz6fpXAgkk6W8aH8Uh1tDH8=;
        b=zSw3ldU/YQlfTrwFEq6JCUysoWP53FusEWrytqu/mfLez4ElFx3dvHfjqHVoCpFz4k
         VfxsrXH2hyLVoJJsuG5ytIN8NOEmGLsca73Ollbhee2lvWfJqa0xHrx+5ozUYWLFc2PG
         /VlLrAqw2EcUzr69c0DdK4zGbYujBK5yZnOeiKM9tKPCdYM+T56ZsmWGkmgrX/DtAdrk
         YeuyFD0axjJT3cy5XDofHkDwUnvEQuyfMSukypQsy0l0kerso4Ph+PYs1e7catYTSYC1
         opoKxp2CbbdPskGkxQl1yEfbB7O+g5upoY+PPcv5QLnoK2RK8Dd4nrGEZT8n79vhmCMF
         vuEQ==
X-Forwarded-Encrypted: i=1; AL+hErEXIRH9PeWOWVc2a9PT0N+Qc7sxLhrmAhLM5hJn0JrKvODcJ7CSlV9XVdNSkXuLcdb+icaMQIegiMcCopBS@vger.kernel.org
X-Gm-Message-State: AB4q+uEt6lIfB1NXPeLCcncvqYF8jBT/wOBzACnuUSkZb0eEjKMSmhGX
	PyGi/poAfPkBMQhbP3Yl4uGbT5OBV9pCJ2S70khlAPP8GCkM0RutuvhVgyVtQiy1K+AvDLF8KFg
	+rhso8TmCjeXAqB1UwHVNkY6JjBXWIftqgC+Uf+UJQ8sEbg39+T4DArAnTQEigCJ9/yfZ
X-Gm-Gg: AZFdTZfy1H+d5LBdJCf3wQOG7n+BrH1kz548Zx1tH4q9woy7jzz/ESFVH+S1yMA6gwf
	IOJumVR9eDUPBbRQHMk05YytD0cfLJImlHiWyg2RqKivxbbN0N+SFuZ8Ej0YFfqqUR74t0da9Gi
	qQXMJYZeFOeFpdHrahmPmuwZ5OIZBlNyg6+4U4r1iOT5a2gBCPfq7msoBKoxMHVUbvRBTOJ6i1i
	uaO8NiWs9+f7a/QvIAAbVFtxhYSj7DKIXC/HRlracRSY67cOkP+Tr4eZtDRGsqB99C3QegvA+G6
	MU+z/G4eDBp+7zw9RoqjtNoDyB3fiV1mNMPtixuvuiKdb9YOvB8LAKHj/ZVPYCjzwttH+4uyaO1
	D+MJlQT9CwwufwL2Ch4b5zfUt3yorIzaZiTSKV8FB3fxVt5OGH5IeOgJ5U0amB8cCZnRfNaAIv5
	LKVhoADHC7BRsPN/3MGyhPeOBP/xdGeddly6Id4qtHyhgdT7T6SK0q1zTM5lIKwPbzRsscmwRvr
	uLPZSIJsOksnkg1LAfb3Ik4E2B+ZqCP08st5gU=
X-Received: by 2002:a05:622a:1b92:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5603005572amr28344701cf.31.1797330326735;
        Tue, 15 Dec 2026 02:25:26 -0800 (PST)
X-Received: by 2002:a05:622a:1b92:b0:560:2ab8:6cd8 with SMTP id d75a77b69052e-5603005572amr28344411cf.31.1797330326182;
        Tue, 15 Dec 2026 02:25:26 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:24 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:06 +0100
Subject: [PATCH v5 15/15] media: qcom: camss: vfe-1080: Report the address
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
Message-Id: <20261215-camss-hw-ts-v5-15-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: RMkm2wkN37vu7Aa8QmTatvpqs0rqorns
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX6McTdiGt8OSd
 +t76WBAqTXs/PE4Qah21uned4ooMOFcUQFcwjP02ej2UKhR1vJ0rSci2wl8dNZlFo2Nsiw64aoU
 bJgerJ/rN/l1bVDKdLGJ93kbTPxE8S9UZGt4gAm6E3Pu2FceKDHzT6cPzOYITobxBN2DK4A0wPF
 OYNNKXX8NQLgMuuTSrLGuuWRrerFNvNiguv0I+0CJmzgd2qIAeGJMek15QHkSx1H20lwG0J3GtA
 ckGTpaURcLGaoavsssdA5T6krsWbcpADET6zT42X3ibY9WvPwmO+EwF91m6Pb7RyUlfHLL5jFLE
 V+o/2SDOMb3wkgJ2DK7EZKc84V88LmyX3jeT1Ri7krgBsroPtXaOihllq488qa4LjJLZnrRUef/
 HQk5HQ9Qg7M19c2FBEBvy9Bn5mOLfIQ/u0IzqkqBJaOVScjmDwc+4IVHImm747rjpGgKb8FwMky
 TFzevuFuxrIpUyKn4OQ==
X-Proofpoint-ORIG-GUID: RMkm2wkN37vu7Aa8QmTatvpqs0rqorns
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX5gCZeqjszAxt
 jp/8JYMoPxybxJM+SsCVGa0BHKYA75CR/rogVy8Z13eAmBFJ+XtZvTF+dgUYWiuqmCVNK0K+LiR
 7EgUg5y+xYuTcg/eECZ9/Rmi16tSSsE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b211597 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=uexMIrN4u8wg6xRLgp0A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

IFE write clients report the start address of the frame they are filling
in their address status block. Implement the operation reading it.

The bus holds addresses in 256 byte units on this generation, as the
VFE_BUS_WM_IMAGE_ADDR programming already shows, so shift the value back
before handing it out.

Not tested on hardware, no Kaanapali board available to me.

Suggested-by: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-1080.c b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
index 68798f13fbea892d1e37f396a57c7b7f5f8d22a2..4460af03d3b55f4f035eafae1a9091087d61caa2 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-1080.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
@@ -43,6 +43,10 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x560 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x564 + (n) * 0x100)
 
+#define VFE_BUS_WM_ADDR_STATUS(n, k)		(BUS_REG_BASE + 0x590 + (k) * 4 + \
+						 (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME			3
+
 /*
  * IFE write master client IDs
  *
@@ -127,6 +131,19 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+	u32 addr;
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* The bus holds addresses shifted, like VFE_BUS_WM_IMAGE_ADDR */
+	return addr << 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
@@ -209,5 +226,6 @@ const struct vfe_hw_ops vfe_ops_1080 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

