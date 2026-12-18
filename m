Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594978;
	b=i8ENBvc8Q9PE8K3yCY5VgUJsrj/Zv3meDwcAuQG+9dppuYO7chUUUf/Ub3KKkts9aqs1
	 rLeepTLqOPHrBdM1BLZyZdOr7JNw3rKj/FXo7VCQrgVuiqnmXrMxt42AsFTT7XO8ECf9A
	 AhWkaWKn7NG8WVuw0i0RkAKokoe99tEWjdCFnmyegtZmahhW+a0zwavO617om3xM8dn6J
	 ObDmAtkw83xd/DwGU8xTkho80YFMdSF0GZ9Gau3rFX2CO/5ueR52dtUnh1z3T7rZ7xZuf
	 0aXnh3dkGdqE4Oero+ji0Jfu4b+HcVgxs+Fsb1wbBFHGtzyDN5jFn2VyJicpo29zH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
	b=QHVKu+HE8OXJIUl6LogYYhKkQ8WwukFzXAUB8VOgkc/sZQeM0Ize2zo3Jn+lEqTh3Ykd
	 tY6Iwafvc3Fp9+osSNHE9pxNPJLJRLw8SbrPNgS1qrUGKXKKGqLgUF1xnhE4wnM75nGGe
	 bvwTpXtS/Blc7EP93Q1bA7kR9jL1ppOy3S0rF9bwxG7hpsoB8R4LAARPd58O2FLpfCM9y
	 Yeyaksi/H9uyt4thlvrCDKrQ7eYKpBvhsCKje8DSf0rThYtvOHMdAL0l4YnbZl51d6rpr
	 OI+RvGdLtSPX8H6xp+hRaAx3UlAZpX/4iYg5Kb6GJPLIwL8qhW2YVs99KUheyRZ+x7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+vgNde1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0FC606A69B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0FC606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+vgNde1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsOe1523763
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=; b=mnxwKceEPiT+VdHh
	yE749ckd5zEYlFoy7z18XcwBB9zDvC1NVBOPYkdENAsJpG8MNrA20MwUgQkv4VzD
	D1K8GAHRH8ZDg5FTtx9z2VOrvGwoPPvd5iXIYS9ICrZdwE6e9EM8t3NG6Ro2BsQo
	v+VjwVITqrhnpc3CireuY0dTbfCjdd5PWUsjNoxewj0J90rt1M15BQvDMMP+nJtu
	LYwZ2j3hdolKEvf+6LBmQ/s6sAMsFSFcoUXX4sJ3+IEaPYnde2N+98oNK5Tm2bI7
	FHah/m0FszLdz+ChBlKTXXOj4ScSHyuWBwBsdxGa3FLyhQhKXIXWu6j1q+l1+DYJ
	x440AA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so359486085a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594976; x=1798199776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=T+vgNde1X9kbtDVvb6iU0IovVRfXC5uNxlRY7dnttwf6P/8AbTKDMFrqJz2jleY8yj
         J+Jrt3QF+ak+gEBJMmJjtvUwM+MPpGlUWkrxJZP0R5nk15O4YHgUYrTTGEVdSS81DfFs
         WQjrlgBNvSDDKjyO6ZEorFHOMAmmyoP32+Z3bQLluzjjuzOwzoZt2QC/W2qSFHy4h1eV
         WGSpLFUQ5mCOytqjr1muo0w8I6byEINBY2aJHAq+osnXiJ08/OYARrDNipTv18JeH4Vq
         g8ELnZACdpQDxHCbNNqk2ZeNMkUNhpUPNaDKg5xFgcidQTaqvFtYbMR/KDCgyzS6/Cny
         X52A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594976; x=1798199776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=05IlZ6l+wEZ/A235S/rz5aht7csZBtHPfhrbsw/V6tTuEG80Cx0l0tQHz9Hrofibi2
         a+GEtesD0wGF/Gu0EJeQDOyb2Mu49+OhY+7CsVpq23n3qufpxnKWf00yArF8F8CItynb
         dJZBUVeXE+Nq8LApRuBRUzXE4udsGJzVeyflUNUcuFatEBG+/T2Wc843Wl17PA35+1ei
         3yWB6JCpfmI934koHIUgPxKpVDCnqFv9P4PXb4/nuUGwJmbenYmmRTJDTTUzhnL3ZJoF
         13Sbc99zafgAUim+GUbNwnEYNnG9W1B3FTDWzuIs6PiuNrNq1OCVLzQKBKzgmtGZ/LM9
         8nYA==
X-Forwarded-Encrypted: i=1; AL+hErExJsWcq/ZK4xiEVgBpIpO+eY7qhee2NPlBMOeQFDeo03Stf3R/6Qgj1VuG4XMgsLKr/oFU3jWrxedY8sPk@vger.kernel.org
X-Gm-Message-State: AB4q+uFShNrCNb8SRV3ktQSZcBp/Y+MDQBNHWcfU88d9cip++ASa16XW
	HJOSE+N7ZJA15+DJT3xO9Fu4q5+7hgvLzdGVpNEywwtiU6oEMY296ZdzLNy/F/U9s3sDdSqzP9f
	mUGgLEtsPfJppwe1/pMtIRk1PB8VMitZZpP3hfgNcwZ3SoKNWjDi2fhCyBRCDFAtDkl5A
X-Gm-Gg: AZFdTZdYraM2LixYKwIBtCaUi5yqxb6Z1/TZXLQszxqsxeYnxC7HAWHB2h23swt9Hac
	bMq6THIssW79Fup9jYj4e8ESCW4DgPRdMUU+gx+4wBs2zEIrZeVVC+1fGj51fIfkPY3eoblqcW5
	HiZAifD+g3OK0+kpG6Al9+SlDndV5S6LMRGjNLBAQTNW6W4DtKgMNYH6DVrgHQwr7XWXwLiJ7RG
	TFgsBTvHTMRPbdBGpfwW3p/WA1Ee5tR+jNkwKYmY//rSw6qgRfOPUY4hrb32CDbxNuI9VA9Awd5
	CKTxqWK63nVY77/OZ1YCfsEKqqTKG4mLUOBpmJPRGDhGzGrqcKUN//TNVVFgsrneN8jVHYsAYVe
	wynVkhtmLC2gwL2SaLfbB+jcfMeDbQHiNJlCBCIw49YkB186w3H0pb2DAFu879Y1vaj3amIx9tH
	ZIQYunZtdrA1Dvl8fsD5d++YQ1nLFXeMckuZuZn1ytXjww6kC1dwHHQ5XvZs84FTuZ+zOEAQw5
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348753385a.43.1797594976500;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348750485a.43.1797594976095;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:37 +0200
Subject: [PATCH v2 14/26] media: iris: free the DPBs the Gen1 firmware
 returns after a resolution change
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
Message-Id: <20261218-iris-gen1-fixes-v2-14-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2296;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=15VMOIn7CKsXERVQEtj5TiCcx1za795NlPZyZl5ffqs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84Euj7UK3RXb4xGH3iaqt32zNDTL9Uux1Ic
 eQEjY/mSHCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1QQTB/9T/tfQQp+yBSGUwQjCvjPvAJ1/Ij4RgFoHNwA1mF12BUiH4RLUg0sVb9lR7qmAnfTlBmO
 r7GImTS36SHmbBobTHHUjFAAvWk5VJ4hFFx5gmmYhos6aASDnu50Loab231AfT/zQ+FYql6UyGy
 HV1n5ZxTxvohCRv4fqUctLDF+BdKhDr3TBcuVLyaasPhKFZW/ALs5f04Ek9w5bUxOuTeGR4OrCY
 Ox+IHO6Ydb9Bvng9hUpLgB3/d2RQHnWnwFAnum8Zp486EAvM5x2IYZw3p48ybM/Sxx2wX4QNXPs
 /0lT5DTQ5oE6xAyK16Uhg6ZWOttMKXrMmsDcatCgWt0jkz0m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f61 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uWSumr-rqZn6uDwCHqUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: ipfa2bo9V0w_m37ombxiV4MTzpXTYEmn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/zJIbpznaM4b
 KhBwon6k8g4V7GDX9Q5thcUfvIxHFRRY0Cks6w/nsL6OpBcGrtS0eu0t/yMxDD44y8M1Ae3VRw8
 2E3bnA+gT6M4nTiu7UqqgRatBchmKKqb64Qn2f0cPmjsVT6NYDxjn9BHlMN9mCwHvihncbtwZiZ
 599/tJSA31msacIhfxrHxPPa2Q120zD9r7FTDbTLN+yEgjxBiWqcaPsMa+/0jP5FWj3FEyqy4tm
 e3KuHbGKFl8r2nz6XHWXiXYmX8+EoCWmWFUNCSFx74zJB6ntlI+ECPYBzkM4g4iyMPV1d4sQMhZ
 hF8SQ4t8s/5CCwbIFOzyDwfVy7Q/O428h691vY3FqAsEunN2gJTZ4G4phFmV8/UTGioVTjFEf74
 4BD4RmWKIBP8DMKXfh1yG1nhUI5VhVMmYnAl8bbIOMHESLHxqVwjmkGwqOXspXpxWGkZ8eTmnuh
 i9gx1adHbQciLlgW9eA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwpA2AYpTJ0JF
 m942NLobQ9u9b53MW24vtQwQCNnKW3dra+hPv1txNTmeiYalEIK/wM7mx1uvlyDN4VFxboohjoD
 cmzJ9MGu3OQpY+XZ5lwfMDW6C/2rP24=
X-Proofpoint-GUID: ipfa2bo9V0w_m37ombxiV4MTzpXTYEmn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

vp90-2-22-svc_1280x720_3 crashes the Gen1 firmware on QRB2210 RB1 and
on QCS6490 RB3 Gen2, after a resolution change that needs bigger DPBs.
The firmware keeps some DPBs over the change, as references for the
next frames, and iris doesn't destroy those. The new DPBs, however, get
the same indices as the old ones, and a DPB returned by the firmware is
looked up by its index. A new DPB coming back is then marked as an old
one being returned, while the old DPB is still in use, so the next
resolution change frees memory the firmware is still reading from.
When the old DPB itself comes back, iris treats it as a free DPB that
can be queued again, although it is too small for the new frames.

Look the DPBs up by their address, and free a returned DPB that is
smaller than the current DPB size instead of keeping it for reuse, as
the downstream driver does.

With this the svc_1280x720_3 decode no longer crashes the firmware on
either board: 6 of 6 runs complete on each, though the output still
doesn't match.

Fixes: 7c452ffda30c ("media: iris: Skip destroying internal buffer if not dequeued")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 7f32c16f75a9..94c40209c32a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -447,8 +447,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(iter->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (iter->index == output_tag &&
-				iter->data_offset == offset);
+			found = iter->device_addr == uncom_pkt->packet_buffer;
 
 			if (found) {
 				buf = iter;
@@ -473,6 +472,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 
 	if (buf->type == BUF_DPB) {
 		buf->attr &= ~BUF_ATTR_QUEUED;
+		if (buf->buffer_size < inst->buffers[BUF_DPB].size)
+			iris_destroy_internal_buffer(inst, buf);
 		return;
 	}
 

-- 
2.47.3

