Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405307;
	b=SIVflYOTfqwHDSjyyAVhens9K3SC0AO27WgC/cjBS37u09wH2a0HoFFxRDOJDp/7ZLlV
	 IvKkXKgXz5Y6LrtLherxQCB5xsg7Ad7sxWLpfCvQmdUxKt9B64eGdLS0eoqZq76vZ4/FU
	 HGUHolWSA9BtBjnUeRlxd3lH0cEDFM4Xg4TwH6RHm11knHhnFOIoyA3Liev9MbvhtcEV+
	 KFgpqQobN8kVYwsAUMONT37QTvLdxpP0oXsnvO92CjapCEXi3ZVCbm0z2cFarv1BnCI1s
	 8YanXG3c3WPszNJK35oTZQBH0ZIQ0/6MqPniHve6Dh/O642t0ZS3z1FyEcmHC7tDbVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gdQFQB0REPjro5g0rqEOCrkssESSSCXvZy27RBcQ8s8=;
	b=yeqa2vEkE6/4SkXRF1hozZIGXrvSmFxQ80rJFTG0jZ5B/VXTYCUlqVKpgxy3YkFfCmVL
	 SOa/OW9qbUXehm8FkzGyD7+XgI5L5F0MW87SHMbs+M4/xrBlEkzaIlA4eCsbVeI1SeuM+
	 nZoyOdx42+VZceWcB9J9N5aL9S47o4KrvI1TrVE1lvp2pumplZ2GNoqB84VGpTscO2z8R
	 MYYPaStsdgWOTVlqdTNJ4uey0fDqPSwZ0SbbJC7eZpe4vZKuOWMB+4duOKNrIPHbqh4g9
	 bNPBDpmUjZbA1HSFP3396eMFpeTCWHy04l2KlANWx2WhQwDmPUA+7C3yzVTcPXLo0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIXPCJqe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Od3Z1eec;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03159606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03159606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lIXPCJqe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Od3Z1eec
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b8Uq1744309
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=gdQFQB0REPjro5g0rqEOCr
	kssESSSCXvZy27RBcQ8s8=; b=lIXPCJqeSF2Yn1GUEV3QlRC87dHUowC0jVT/4B
	nDfFEHbGEBw8FHZE5lvHbrlFmq7+38E8ecZjGAmEbuqINsMfHuzxmLcwt9Sijq/1
	afZvFxmJZkaukUHwpSUwuOuEEhohebJhXrFpReFve+fHUBbDZIbWDy2IYXTOzl1n
	hHJqlvdwf41OKh7YxsDCr44ZYFl1hbxoIutwSio7a+K7WEL9QlSiYThM9IxRRdjF
	v3MQ0fSWvsWwA8SwKyrXHMwK7nrJfiAxrH+B0WP1xFiaz8NPG6An9/xhBuaVZ41V
	atoyG07WdtgZsDA4+GnGAQ4/u7nxQl2997YZYB/Ize+Utu6Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfteac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:15:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a4824d836so3195532eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797405305; x=1798010105; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gdQFQB0REPjro5g0rqEOCrkssESSSCXvZy27RBcQ8s8=;
        b=Od3Z1eecDoc1c07VBm7i2zeWc37QOmBEMjSORiP98mg5snlYop6zVKqc9tltlhldam
         ECULAyjowadTvQ0n1kcM3OPDn+rIJgis7s1lqQKhZkH3YfKYHcPkgwHpQ6zdQ6AAVZnh
         XXY8tfwKSP0fjUPZ9Zua/E2mqVj1HS910gQJSfsHaE8XfK2l9HchDVL3DqF8RwdARyyO
         sgi5KVePbcVbwbI4OzoNFdQajbkZVsMDa5k9vDgMni2S72LloxwKtRNNHlMefJcAjfB8
         1sh5rsioVjV9DfOCkr4eUd6z87BqPimhjnJQkNiDOMa8OShx8t4jbgoz6gh2egJje1mV
         TFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405305; x=1798010105;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gdQFQB0REPjro5g0rqEOCrkssESSSCXvZy27RBcQ8s8=;
        b=kgNO6tIO5Z0B64TZiJqJQA+AMW7VZTZRAC2xn/HIi7oSdKKd5NRKYW+aZtUpWmekzT
         PvHU7hyZtnDtNmWwcNzzIEpluXnvusmRQ9NwWPfcR1Hd2le3Zuy7/XvyEFKHRdgyR4sj
         H4jI/Oa/ykaovgiZ5I9qgDj88qx1CPgtxgUBWiX389UMpZcq0myi3cyqI4PPIF0BTwYh
         xdpMQ98WPdj/guzPbsevXb0ECvpT5RHrzPQtJ4m4PUs8KJhW+M1Qce+3sWuVLqSRiIwV
         P0WCOBU4tTHj4BbhvFTQvysPLn1hpmIsP5Cr/0UgMZiqxPag+yvcKOjPO7AKEmI1GOzt
         vJ3w==
X-Forwarded-Encrypted: i=1; AL+hErHsefPq40tdnAuaFRtFXbrjGTojp+MyA6Ewd+FtwHLjtF4Xp1NPajcwBxj5YCUeBQ0tC2xXJ/QFcvPI/U+n@vger.kernel.org
X-Gm-Message-State: AB4q+uFEK9jGQbZa1knbMEwBNDglnV7JdHL8xZ7C/a1F40NpEUmij8N1
	rtrXeZB1iTINBjUPBpR0sJJOzx5AZ/E0fzwB6mQ5uubfasGdCZPJq4BLgGwemiJGC8oFr1jOV7t
	vc3F5QH99OSbALV+OMJTEpJ9DUkK4FgFTVgHmeIq+obZshbJPNi0Tkw6ei/wYKomg044ym4gYSJ
	7H
X-Gm-Gg: AZFdTZfh3JfmlGogyFLFO0C/D0f+tgDDmpR25dlt7StvNxx1VYZQoLP9aBrfoa7i1A3
	+ZbjhcyA7GJzxwMvWRUgXmD9/jUG6sLzadwYM8WOzRTXcTYdpvM4zsKzzRCOvV1rwqr4VKp2A5L
	dLN6Bute4sNV5mPlm9d8wIF6ni86EfwI3wOyBPC6b8Wnrv12WFWlGezgUDhwqepRhJC1ve5fyrS
	Xn+ZZ/Bhz3LA25PvXj+p/HIk49F8AfaLwq7/Ybwxq4HKEymhXSa71HuJJtHb13m0/K1AA9oJrYh
	CoIEDWn9VED+Xc1I4drNrZTKT0l/taC03AuZMgftXo8hduH94gDlc+Ua9JZroPg3YHPWeKqy0dx
	sJDNC8Aqwl9ThZ+PqemlgfXnoAIwdUyyk+6bIwZqflaZKvMX7qcwuVVIO76O6I3NoFSYbqrmopv
	qUdXHjgtnDqslCvvQ=
X-Received: by 2002:a05:7300:8ca9:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38a575fa8c1mr1584786eec.6.1797405304653;
        Tue, 15 Dec 2026 23:15:04 -0800 (PST)
X-Received: by 2002:a05:7300:8ca9:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38a575fa8c1mr1584741eec.6.1797405303983;
        Tue, 15 Dec 2026 23:15:03 -0800 (PST)
Received: from hu-renjiang-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5e9da03bsm420036eec.3.2026.12.15.23.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:15:03 -0800 (PST)
From: Renjiang Han <renjiang.han@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:44:51 +0530
Subject: [PATCH] media: venus: Fix OPB buffer size update on resolution
 change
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
Message-Id: <20261216-fix_drc_issue-v1-1-b71aec516a0e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGo6ImsC/yWM2wqDMBBEf0X2uYFkjan6K0Ukl027D2pNtBTEf
 2+oT8MZZs4BmRJThr46INGHMy9zAXWrwL/s/CTBoTCgRKNQGRH5O4bkR855J6FdZymq1ukaoXz
 eicrg73sMFyda96LdrhKczST8Mk289RU2VLdoYpCETUmjXWydMdpisA3Z7i49UpQwnOcPWFCCd
 qsAAAA=
X-Change-ID: 20261216-fix_drc_issue-4b9aef18b432
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Tomasz Figa <tfiga@chromium.org>, Hans Verkuil <hverkuil@kernel.org>,
        Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Renjiang Han <renjiang.han@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797405298; l=1942;
 i=renjiang.han@oss.qualcomm.com; s=20241001; h=from:subject:message-id;
 bh=94afeAAL9wondFKUuAGTP+zTgz1oWj1kGbrco1+gL0M=;
 b=92j4+d3cly1wTpHuhe9v6K3uW1PULcSOVoy5TntZVuImfcTwFIs3oqgVwaouhXDz5JT3dInNV
 0kf1GFNtNxjBy5XIlEJGahUftnEbuxdX+a7MeWvUEuZsj0+d7T+hw//
X-Developer-Key: i=renjiang.han@oss.qualcomm.com; a=ed25519;
 pk=8N59kMJUiVH++5QxJzTyHB/wh/kG5LxQ44j9zhUvZmw=
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b223a79 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RgBaiV-mnLUsgblp_OoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: Xhtjxg-1e3rwSR_fXFm2wcMgXcXmD1Tt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXw974XQEQ2CsJ
 TxJf2GA9t8yFYt8eRLtz5S3xh1ZsOfxQNw024xlkBqqppxRwihwo5SjGVXDrVmDx/K8NVEqN4Ra
 t6YqRzfI53v3YjeFqq4yU8fyF5EhhgTCG65LloAqTtwlZDn18tE4Lj3oX4ZXPvreQWZA/29DIvj
 O0vkEeHWRD+uqkahCMJjezizR8idEPb5pKWvvrmoCsOjw8hpFgBhm4GV14kfSwAGeq4B+9FAHHy
 jNXckQxNeqc/dutqd5QoD1Q6+RDk+UsAfAY2GHoeXEfmhXfZOqZmCQvw6eZEVuV5C0uO6w1ugSi
 KjDOB5h9O64bav/UYu+sb/tUSajRxGo5zjx2YpizRFbXmQhDEQSBgnOomX32mZvW7uUXOqqJE8B
 LDaXsPoZQFM3qNxhixuxxedNNK++HuVyGv8jo/jiYi3ncDwOOwJ8Jzb9Ow/AYVx3kktrcMrT7A3
 MZejLO2Il81lH8mhB8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfXwM3zfHxtYjvA
 6rPwaIOUQiutMGU/co8PFECEG3wE2h/U6nUj+oWTUPnqODUrnA0QNCr9+iSwx7IND1WTaUwLf8I
 qa+ULNT86UvSmqyEu+eKS9f22ao1D/c=
X-Proofpoint-ORIG-GUID: Xhtjxg-1e3rwSR_fXFm2wcMgXcXmD1Tt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160028

During decoder resolution changes, vdec_queue_setup() updates
output_buf_size regardless of which output buffer type is used
for the output picture buffer (OPB).

When the OPB uses HFI_BUFFER_OUTPUT2, the new buffer size is
stored in output_buf_size instead of output2_buf_size. As a
result, venus_helper_get_opb_size() continues to return the
buffer size from the previous resolution.

Fixes: 130c0117e853 ("media: venus: helpers: add a helper to return opb buffer sizes")
Signed-off-by: Renjiang Han <renjiang.han@oss.qualcomm.com>
---
During capture queue reconfiguration, vdec_queue_setup()
unconditionally updates output_buf_size. However,
venus_helper_get_opb_size() uses output2_buf_size when the
selected OPB type is HFI_BUFFER_OUTPUT2.

Consequently, the buffer size from the previous resolution
is used during capture buffer validation, causing VIDIOC_QBUF
to fail with -EINVAL.
---
 drivers/media/platform/qcom/venus/vdec.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 4b8bd5cda2dbac88aac3ef638243ba8be1b6b45c..3dd98eea8911537c92b8887f2b8ba3a024c9f9d7 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -1011,7 +1011,10 @@ static int vdec_queue_setup(struct vb2_queue *q,
 		sizes[0] = venus_helper_get_framesz(inst->fmt_cap->pixfmt,
 						    inst->width,
 						    inst->height);
-		inst->output_buf_size = sizes[0];
+		if (inst->opb_buftype == HFI_BUFFER_OUTPUT2)
+			inst->output2_buf_size = sizes[0];
+		else
+			inst->output_buf_size = sizes[0];
 		*num_buffers = max(*num_buffers, out_num);
 		inst->num_output_bufs = *num_buffers;
 

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-fix_drc_issue-4b9aef18b432

Best regards,
-- 
Renjiang Han <renjiang.han@oss.qualcomm.com>

