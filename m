Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041088;
	b=brrp2rF741lvQUODgobSlvGqC5L//n6E/1sNwTXpz96HpySzuuYwj83+lsrNPZ1NCEsh
	 6ISicUje1d8UJ32DWDplfZJ3x6r+u8XhrmA1Ur72jYYsk6kOYpdKmmBq3axM0e8CiME91
	 B/M4x9bUSgmtiTLaVPS6SZUkd4wiD4G2cbiwG6MBVEBshxMesEGyCnqd82vOxgo7aprtt
	 t1WO2xQDRhkBZgOw42DK2qZFLxguLqYaDP1azrHtpBsxQ7hg5B9oTLb/b/BySD0YKyn7u
	 96k4MkIiba18BvcDDrI/kZGdl5XijnPgxJhY7+TbjPGaGfuc7eLV0QCNepqabT7NJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtOqVy5a4Tk=;
	b=3lyeHbEbf5R7BdgXJED6mudLr28CbZqJB6BSdj4o58n6LD26aQ3RDm6WYLWF9iD7vsYJ
	 wxKlRJyixWNorWMJn3mu68nCSRc3d++y1tUXRdhBhKOT25mYz0dexS9CnSxKlhQetsYN8
	 980BE2O3/hIea7sl6CrlMJL3rl9j/iDvwxt3iDGQyKjGjlFIPlaGaNMF7lIGCenOhwweC
	 F/Tk35tvKMKiBprf5NvBbBVl1lqyx9JfuW0bLyGoNejteqNZZfPhAK9jl6gKxYI5vNWO9
	 qIeulEU2Wbtt+CmQb8lR9q8jgTPw4g2HTrKisitqdZWYDEGlMmzn8dmw6EFSfJJPd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V9TCK8D+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A57sRjtI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075E7606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V9TCK8D+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A57sRjtI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4cwo3431580
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtO
	qVy5a4Tk=; b=V9TCK8D+TWVNIgW1bBMJRVLD/mT1euLPCEX+boeTnGFyj5RI2s7
	bPlmfIldTACgYbjoQVWsT6o9k+eMOeTA6juPrvJjDiQtH2r0uav5Bw0AyPrJ+oNG
	mateWXyykckOmShMlYEizr6I1ze2mrBCnzwX2cMKei4mj+tO+1ov1zC9rj6xJq74
	aG63K1P+b0rGymemFr7ANP1liHuzvSyme7aZ+MCxl63Ra+kPoCTrBjInAJliHGxZ
	Wha+1HKcJGPvO1qbcAMWwyeFDLdxXxD2DJQRk9cuE0BrPoJAbOfUdbNZI5qYpV05
	a5uqGqWAq32EJbUY+EWoPUyMVbqOmakxLow==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyg91c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:18:07 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8628955a085so9935240a34.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041085; x=1796645885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtOqVy5a4Tk=;
        b=A57sRjtI70WsFtRg5whMemKqzMQIG7If+AeNtt4DAHpuUjdLkF3tvV5ADj/6SJAhFL
         0MmXb0PlqHk94Ky2jTwTqrV0aRiJvJsEh2eeximtTKGWdO1omEizXP+XyeHtw2cfnVrb
         T4DK6F/BXEmulYMMCNATUhw5+8Brb1fMtSrNS36tC+FeHV1pK2hLpNHgB/AZ+71yECYM
         zsuvZJTmuWl9f3IjMx9dYFN+Lpvn/yTbmLmndoW2yJUreQzp1i+wIZVtYqZAauzXTyF3
         3f+v8cZI/oPGIruvXTAFfknf04EuuGNqr9BprMXkgIgmDbcpPT5lUmRiV1DrgxsMdbZJ
         bQBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041085; x=1796645885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtOqVy5a4Tk=;
        b=UA0ks0eHFhuyZ/eh3QGtZb13Kx6kjDdq27DOLI7HMfkorrII2eglPzNPbzRkqtd9Ee
         iGRPlqQTkfJ4/5U+ypTO+rRtpHopn8TIgJiYoUZ5Z+hAHCe+cqFK6xCqi2COvgcJ3KCS
         sQev6KN4u1cHQnzs8uHHFxtfxhS4G4gBSbBcB5oJ64IocUPSeq+/FuswARmJNtS/Gply
         C8QgT6btFOcDLF9WuM9a9XX1C2NJizDUkBxgF1rUcRpxsS5lj/BNxBXdE+XFh8+5JAgx
         P8wDEk3FTzpnTbqG30MHj7vvxCmYasmjB6lnnRIxJT7fIaNwV6WhzQe/SqSHiDENP58y
         hWDg==
X-Forwarded-Encrypted: i=1; AL+hErHJHznuLFxS2Gz/qp3XSnj5z7GlZD7EBFez0KjVLWeTGuSqC2p+FtRxD+N39vYwsHGahpT5i44Ijb+qHJze@vger.kernel.org
X-Gm-Message-State: APuU4Z/uNWXR5wFuAM5wrqM5u3SS10t3MY0og8G0H4/u6WxZmg4UnVIy
	ZzDb/wtnVJWqFsNyjazeK1p9HvoYJukiZyQSvN12gs8CsZwg3+/vgOAFCkUTV+vj6YkBCQSjs78
	6hlXDIDdOmTKqfyDEqG0+A+qZC9xX7r+JKNMya5LtJGJ80AjxLHfPQw4rVmXgCuZq7nui
X-Gm-Gg: AZFdTZcU0WN0FUMTGJ1+0NHK/X9w/C/EBDrJRv+c+HDRzHau1X5BmBzan+fdmbmI6XL
	kWSo5lFBuNCaKjety0wvyLp3WqtlcwYFBB9MtbBkg+C8/sPSoFO6xy3GeLI/6RmnHxjrxwYI3XR
	Fx/SnB1UQrpx5bSp9hPvvmtjYGc8k9h3a5X5v8OM0WtYbu+ZbwxBCICX1Dwi/G72YO/eajKf5iL
	HymGKVwwMkpaLZJqqJ2htSFukdEoMKU3+xumWtbthW/iBr3T/g2FpqzAfsy6+ZATqM78ucT7ofh
	2H+D1pM4a3eMY+ksq7iBt0lgXF56Ni3fpE61KulV9tcV3ntoZh6SdheoJF0cplD15SHjkdB1wbp
	LdBCtrglFM4rbObxUHXlxHv9Ml4nHDDrZTFIIGi2vgrDYtdjc5QZ775kptW2ACHcDqhltZOV7FG
	26t8tDDcFPvUdBYtRuClAJMV5lzLanHhNQo651Ag==
X-Received: by 2002:a05:6820:a10e:b0:6e1:d890:3825 with SMTP id 006d021491bc7-71b39402c96mr21169306eaf.18.1796041085482;
        Mon, 30 Nov 2026 04:18:05 -0800 (PST)
X-Received: by 2002:a05:6820:a10e:b0:6e1:d890:3825 with SMTP id 006d021491bc7-71b39402c96mr21169286eaf.18.1796041085020;
        Mon, 30 Nov 2026 04:18:05 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm27472290fac.8.2026.11.30.04.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:18:04 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: neil.armstrong@linaro.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_pas: Shut down the DTB PAS context on start failure
Date: Mon, 30 Nov 2026 04:18:01 -0800
Message-Id: <20261130121801.802305-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfXxjD1T/feaY1m
 q2k7gC9QrRkl4F6Sx2ihCE+OFUhEBzWyMfMZzaWwloXRc9DxdyysW/j3csx1hB3tFQstCfPxZgR
 HylZDvyOopcg/OmPNMCy13yXT6ltLsXl6SCx4hwQ8XufRYkyc8B4NHCfG8gAm932CCoaUlav9J7
 GJfrIB4wM0L1PGxLqoYZDP/1HOealuprYvjfkbH8nu5y3j08HpF5M73IApPGgpZIkrWWY7Q6ygu
 kG7BHcsmKWaOTX5IkEmTxBX6X+R9aQoB2l8gx9Fsti/eFHNjl3OIy8DzZZCCEDL84S9pfA6SkMr
 BuWbI0GoeL3bPVIO6E+Bt5QmYLeiJNY6/jUkvrqL5iRqGn58cASesrJtDBYm/bS3W+TLoHBORZb
 ws9kr5tQPkjXmmPsbDvZk/k/chK8mrEPMCtiuQztdJd4uPhCUkdIMcM4+hMqA3hCULH8v7dG45g
 WxXYS+47AAp5fpA1DfQ==
X-Proofpoint-ORIG-GUID: KmMoZ7bCghLcD-xdC5D9ToGdRFOE0KtB
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d697f cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=L_RstkPmjwe6B1_13QUA:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX9cx54PMEfQ9J
 1G5t7eqCg858Jct2WXzLaw4f/KXFNMbBprH/MCh3FLaxef2ZgSCq895teSMhmzLQHvLGAlKt0OE
 Q6zHHMvPK4FiDy8KEEDLA+NGiz85gnQ=
X-Proofpoint-GUID: KmMoZ7bCghLcD-xdC5D9ToGdRFOE0KtB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

qcom_pas_start() authenticates the DTB image and releases its reset
before loading the main firmware. If anything after that fails (loading
the main image, mapping the carveout or authenticating it), the error
path releases the metadata and unmaps the carveouts, but never shuts the
DTB PAS context down again. Only the start timeout path shuts down the
main pas_id, and qcom_pas_stop() is not called for a rproc that failed
to start.

The DTB context then stays authenticated with its memory locked, and a
retry of the start may fail.

Shut the DTB context down on the error path once it has been
authenticated, as qcom_pas_stop() does.

Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 80740c1bdb1e..3a6384f1cc84 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -389,8 +389,10 @@ static int qcom_pas_start(struct rproc *rproc)
 	qcom_pas_unmap_carveout(rproc, pas->mem_phys, pas->mem_size);
 release_pas_metadata:
 	qcom_pas_metadata_release(pas->pas_ctx);
-	if (pas->dtb_pas_id)
+	if (pas->dtb_pas_id) {
 		qcom_pas_metadata_release(pas->dtb_pas_ctx);
+		qcom_pas_shutdown(pas->dtb_pas_id);
+	}
 
 unmap_dtb_carveout:
 	if (pas->dtb_pas_id)
-- 
2.34.1

