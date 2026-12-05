Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512346;
	b=ofEv7fKFM7XNX+lg9TLRbLgtJlny9+/qpSQHf9wBaBo4J+lLQmiVKuGnMOr3mumO5AIH
	 jo68IfuD0xIqtfY9h7QWjM7wCrLzu2D8bO9yr24QNIIbGMPTnxwIxWG0BdajbnwvbmPgU
	 iJ0Px/ti82Y7kEv9azdeAsu5uw9veT2uuTF8IWWqTMTExi2gnx4MpGnpd9OARjhX/2W8c
	 6SZ09rm7g47aOvEZtdZ0R9pAeWjiy94fIOB1aDCWNKarFfbFiBdsVXzN6plH7fwljPJ9/
	 1srvtyKGbLssp65pBxgGGciOnGWX2lQNuOFEG9iH0vaDt7jPIkk/4kCyAmXgNSCYO+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
	b=TVMkBFaAECQaewkGuVi2xAXriw6Ua3yQyNlv7z33RTSmRpHWFN88LOBUfcFzGJFumpRf
	 RXmtfO4NdcqZ0p0u0fxyof+ceLXG2NSWIFQdUIAvjT8GoVyMXveIKzKT2AN+RZjtI2iqb
	 S4BoiGLqXJ2Muraw2z2oKQqxkf4KNXfZ6YT1gSMpOo0IoXSaaeUS8yU52MHqmcdVDTOpL
	 6Vb95mX5Lf6DFaSYQupagcsBgEtAeEa+QOEbYvxGtzX9kJfe2heR4VJAaZLU3/GVMj8ZY
	 t+EyGQzxS6kCd6TQSgssI/r4wRewhbJhbu4lDZLAPf+iIbqMzJKamHqGBO2KyjNl1kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iv50vyCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDFau3o9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1E9606A337
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 23:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1E9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iv50vyCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDFau3o9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K60uN3119077
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 23:12:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=; b=iv50vyCdY4WAKnzv
	SDCAESFs/fzOlUspayFUhM8kWa3QNWqLHnVavfRlSovaCFwF2eChb108YF3WlU7Q
	HgsAvAeVBfeie5CM3DT4aTLtoDUocqxRiXKWhmGZa5Lb8j2/B/9gl+CtjfA2ptBh
	LbcL8fC9T2q0o+tyx4YSKltoNNLyNNTBWal20vwT6DSmHrxFEibCfyi5SxSXXAl8
	dV8gqAWBWCZA4sUzN+wmyrUDwqmdq7Hy3QlPhWe2dXLIpeAcijADU6qGQdHPOoiM
	pVwlDM3GY8iMT2Ejdo5p9P9iGPymcwkQrhwyTm/YDAugrbF9uCF/z8mg6wVAAcPv
	LIluOA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4tgnm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 23:12:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a92c98adcso134713885a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512344; x=1797117144; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
        b=GDFau3o96ktdM/n1rFHrEYFNAeX5z/I9DteH8Th4APw8SDjBKSqSkzP5L2pvFlmeuh
         8kxgx2KhDqP5eV+cMG1VEaCB/O4BfivSSRjuwZHuSxGeq5HVqxabel/2AX3OiBGyzaqs
         clF2FAODmTAo0QhAGM85OP77hDY2Y8UgZvp97KrrCluzXGbHbLUjyyxytqPVMn6xoT91
         apZ0o+hMIjytttmrs8CFRT+urtTbAtg/up+JlrxD166lmLtb0ZohweoOmJM8KfgnxwPW
         h9ds260xJgFn4gnblkBJElsMARTmmhdFCod629EB5HUPyYeQpEe4ux+q5hHWRohgNyui
         roKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512344; x=1797117144;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
        b=uYanTJp52vHmXhdmWjdO57yi7+CqLdyIVasy0B1Uf82MoDqbn2QL5tK7e1/GorxF2c
         5nY6pRhAHCrQ2oaSA4uvo+wECu2INPP+CZRpT/PsfSjb6/PbNQfrkwH45yrNk8+Vza46
         ikBqKvaaaJ6kH4puodSiAjPgmgxFdlX0DASOmvhzb49++gDWRZRWvdF5LjCSqevw2PeU
         D38Hrx9wtOR+fbCnByZ5lAmVthU2lHCUYs7tu0V10+3x/CKYFlpA8ARC8zpdWx+UiSro
         ETZI4RVBsDaYooU+m5Qe632Z+ZC86peMls12OTQuPJynq6c3qp+/hypI2wHwtvlX7VkG
         PscQ==
X-Forwarded-Encrypted: i=1; AL+hErE9wxliSFkdZsPdK6mZoFguQoQjOdQlh5OF3Q7Dzl2tNiWRUBzrX2N60i6871S5hNywvOHrVJVodatbVuzv@vger.kernel.org
X-Gm-Message-State: APuU4Z8lgHI/EqrmgfQRaUtF2TO+xBH01A/EY1SQ0zvgEAeGTPzeoowz
	ZaMtl9deOPXM/3mvlyz64tA0/NFr3mox9yXOLjJKznpCG3mlgH1CgLlLB2CMpjUjjo8bn3xjlJr
	RIpfN2cU/3AuTL//JVCnh+xPl0NnfIqlx5xg2IZblhVuPlwpQCSko790j0clfMdU8SNNh7TNKj5
	eW
X-Gm-Gg: AZFdTZdjkM6BCSAXdSknZUCi9iR8gleyoz07DGjxlRFU3Wlq4wimSLYYPYz7DnEd8Uc
	QhOfYIboEc/Byk8qf3JaTL2Ax85mHl2io6dEoubumplylrJr/Gn37Ip8N/Sm3AOi4hsD0eqoLTM
	VHvJp3/32DTeMQUX3UQVntAA3Fdq4g74QPV/iWS5FGuDIEKg0PH6qp7e/Eal6f/O1OnFt/mWOpU
	SNk7+nMbWfc+OsYaRb3QJBBQG7hv4VmIQCj9osxF3LD97MYwDTesK7Eq2TWGARkpGG1ysq2WzsA
	DEXiu698CWixJ2pJ7Ujjn6KsVfSKe6xXmS/9vFVWso/3PlOBMcfAqO6DPG8s28oZXtLmhtEEqGZ
	dqJM3BY/yewnVFcvSYK4faHHDc5BWMZng49wO2LMqjKntCHJbxT1KMS8hs5z5arBvOnCPDzZwJr
	nuSI5jGOuTbsiEv9zmk9dEO/qrRWY4PtC4vutTQ2PnETZ3BhiWYoh56FlBuHlqrA==
X-Received: by 2002:a05:620a:198d:b0:945:fd9c:b26f with SMTP id af79cd13be357-94a72180a4bmr1540328985a.2.1796512344537;
        Sat, 05 Dec 2026 15:12:24 -0800 (PST)
X-Received: by 2002:a05:620a:198d:b0:945:fd9c:b26f with SMTP id af79cd13be357-94a72180a4bmr1540326385a.2.1796512344122;
        Sat, 05 Dec 2026 15:12:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:47 +0200
Subject: [PATCH 1/5] media: iris: give the gen1 encoder the visible frame
 size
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4316;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bSIAl5OYoeK+j0ilqlj9G/wRaQVx/k5bTccspThrOI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpQAAdybPvZ9+fsYX1t6ctw53ApgogoNn8lh
 6YQQnCTpTSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUAAKCRCLPIo+Aiko
 1QbZCACZ5cNI/feqOSDVzSqIo9YjfuycZkziuzB231P4wz9gTDuGa3HnlY4ujtmZGNbt2VHDxY8
 pVnSLrVedzAXucBLiRVNM4+34s7RX5H/UAcGF1y7mSAGgt1au5P7kjnp04hGwvLARkqMhOwq+L9
 NGLZWT5gTXRr0DT91ebyihY7skkUD4DAXbySJV/1/noQtPDzecotR+1aeT+/4v0xwaYUrsSSjWz
 Kdjn+Dv/rGYpdyzpyT/H/dujtfjDsk7RqzrCajUbSufULBekDWP4NuXicVmI1tmIZY73S5En4Ri
 KhEbuzMKdCccmQEpybNHSYnsgqkOmx0DrlcOFRE/VTf1zkln
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: sQqrk6DTv4j9HxxBty_e0c2L196GwOyW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX4MdruM9EKadN
 WixkzdCbyCIa8CyS6CZqeTExnbnMqb/mMVquhePX2z3YrTANURyzSvAvUF9fazIgi7yhthSg30R
 I81prIfpK0OENHkOSnwGwdzQPd5ahk0=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b149a59 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=7Aew2NCHUXjXK3PxP3sA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: sQqrk6DTv4j9HxxBty_e0c2L196GwOyW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX+4xL4G/rNZ2d
 rZcoJlkOkAJHtsfaTuxQxOL32NGjwLYJ7VQlRQJE2lRkikdBDfMuxroAdi2ibb5FjuLvz+sKsMO
 p90iyc7JdnOwvoT5fBALwhKVyjDPPjGejWPvlhObELGbjw8rMuNTLw8dpDaFuRgmuPm+PINmBLT
 cQ7kCsKq7rX3ZtcUOQJJ7vTH9B7JIiXzm2aaeycmnyglM5DMh3Wzsj1IQYStuqp0vKNDY3ygARz
 +f9Hd/R2NjdHmoWlXg09rmDpZrg1N7fc8dAf8IIfnGPiO9/xuNsiMgD8NV/0w40AIzwuTDwlU8W
 14PJROfOo9SkLUnRPUEuZAxjcZmMyIqFul8ywlcf3Nj+ABLjUSUDeKl1hX+3mOw0dfaXp/rHaXn
 ItpfZIoAN1CgOiKj+iNu5Ux1mBfaDJSX0nJqfvLKqICXGmuHt3keBSX8gE0RrYseImkSZw9dD1T
 khbam2xNSiXf/z6Gn1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

On HFI gen1 the encoder input and output resolutions are set to the
aligned format sizes, so a 1280x720 stream comes out as 1280x736 even
after userspace crops it to 720 lines with S_SELECTION: the firmware
encodes the whole aligned buffer, padding included. Formats whose
aligned height differs from the output alignment break completely: the
firmware does not scale up, and with a 720-line QC10C input against a
736-line output it returns empty bitstream buffers.

Pass the cropped frame size, limited to the raw size, as the input
resolution, and the same size as the output resolution unless scaling
was requested, as the venus driver does for the same firmware
interface. The padded layout is already described to the firmware by
the plane stride and scanlines.

Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 38 +++++++++++++++++-----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 862ce20e2c5d..bed0e0adb524 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -896,7 +896,32 @@ static int iris_hfi_gen1_session_set_property(struct iris_inst *inst, u32 packet
 	return hfi_gen1_set_property(inst, packet_type, payload, payload_size);
 }
 
-static int iris_hfi_gen1_set_resolution(struct iris_inst *inst, u32 plane)
+static int iris_hfi_gen1_set_enc_resolution(struct iris_inst *inst, u32 plane)
+{
+	u32 ptype = HFI_PROPERTY_PARAM_FRAME_SIZE;
+	u32 width = min(inst->crop.width, inst->enc_raw_width);
+	u32 height = min(inst->crop.height, inst->enc_raw_height);
+	struct hfi_framesize fs;
+	int ret;
+
+	fs.buffer_type = HFI_BUFFER_INPUT;
+	fs.width = width;
+	fs.height = height;
+	ret = hfi_gen1_set_property(inst, ptype, &fs, sizeof(fs));
+	if (ret)
+		return ret;
+
+	fs.buffer_type = HFI_BUFFER_OUTPUT;
+	if (inst->enc_scale_width != inst->enc_raw_width ||
+	    inst->enc_scale_height != inst->enc_raw_height) {
+		fs.width = inst->enc_scale_width;
+		fs.height = inst->enc_scale_height;
+	}
+
+	return hfi_gen1_set_property(inst, ptype, &fs, sizeof(fs));
+}
+
+static int iris_hfi_gen1_set_dec_resolution(struct iris_inst *inst, u32 plane)
 {
 	u32 ptype = HFI_PROPERTY_PARAM_FRAME_SIZE;
 	struct hfi_framesize fs;
@@ -911,11 +936,8 @@ static int iris_hfi_gen1_set_resolution(struct iris_inst *inst, u32 plane)
 		if (ret)
 			return ret;
 	}
-	if (inst->domain == DECODER)
-		fs.buffer_type = HFI_BUFFER_OUTPUT2;
-	else
-		fs.buffer_type = HFI_BUFFER_OUTPUT;
 
+	fs.buffer_type = HFI_BUFFER_OUTPUT2;
 	fs.width = inst->fmt_dst->fmt.pix_mp.width;
 	fs.height = inst->fmt_dst->fmt.pix_mp.height;
 
@@ -1163,7 +1185,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_inp_arr[] = {
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_dec_resolution},
 		{HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
 			iris_hfi_gen1_decide_core},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
@@ -1180,7 +1202,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_out_arr[] = {
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_dec_resolution},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
 			iris_hfi_gen1_set_raw_format},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO,
@@ -1199,7 +1221,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,
 			iris_hfi_gen1_set_stride},
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_enc_resolution},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
 			iris_hfi_gen1_set_raw_format},
 		{HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,

-- 
2.47.3

