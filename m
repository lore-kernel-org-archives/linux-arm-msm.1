Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821478;
	b=sdOOen7nm5uFvTNPBxleIRrYVke851Ay2r25XqxltWDqEe6uEUw5gL7dmorPMQpskWqK
	 yy0ULsZfI0+/xwGCu8yPm6pKCoNXzWBSjoiDappmAuAtgThHkNyTYOJ2K5ttP9EjT5qCy
	 dUREB342S9YfZL0+jStuWLp97Sl8FGJ00pjHgjBxpaZlsRXgnqpFnAyMH3w9PltyuW9Ki
	 ffZD3xWrdhYGJd04P23YumEtBg4KMjX4oVp+0wXZv1dgttXn37fKJybgADSeynzvtZ+CR
	 1tRHQ25Z08S3HqDg2XQNjrlUMLQ5ep+3u7BrxHrVb91WZKKrWIuynggkRk9uEvP5mmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mDoGiI6449La31Q7U6u3tEHgz8AnGy0kY572GwNA4XU=;
	b=a4X38O9vjyqcrPQQsgYZrgIrWb4sl58ER+TwRDfXOvVTrDnOO+BhoA+bDsiHW/D7Tbm4
	 /dwEmuubiX7y0OUaj/wjX1pdCvbiUtFNFih3yA0xGvYqO0cO8SNRwcM5ep5S1wS+NKohZ
	 Y+gfpSJZhyYc7CSeiW0YSaSfLppegXHKC9VV9+V2JTevq4NulTKcEyv9dedtJvqkYuhpp
	 WsNj8m2uVFUPjJBe6EsObFRohMfRFg1AB7oJvS5V6HO9f/92Kb3s9aaQseKIr+t7+8PcN
	 MRti66hDbGR8AglHsVVWUPJdr0/iNAPMFn5i9vBIaR+09Ba4jJhWus5zaIJ7R5cIxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oxXVAcui;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+A79OJC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF07E606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF07E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oxXVAcui;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C+A79OJC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWjJ1407281
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:04:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mDoGiI6449La31Q7U6u3tE
	Hgz8AnGy0kY572GwNA4XU=; b=oxXVAcuiadq1k3jzgQYvusK7MdoPkKRu8D24VY
	/ofgkJMjfE4BgDRSlZOCbu5o4dsFdQenwA52gqY2OL1s6hk9s+8Kdcz+j4ndwnYB
	GQnQp3gc3SHMAA/2DdJ0fYctL2mLkqNAF3Iy7d8g476vdZX9+xWFLnEJ9pvy2Zxh
	nfrZNJJ4HouP9hmH8O6UrXl2q1I5um9pIrSACSST/mQSdEm7wh12BqE40XwqJqka
	k6Hi+UM5QmbZOAhuSJ/naUWS0UF79UmK2ci6Gfgf4tZ5ey/Gx6bnRlvkihNnvdmM
	VRNGTrQPnmq0Kp3cMANBgaZYw43I6Fdb6IYdBJgcOsCgfhBg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresbgwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:04:37 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so288997e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821476; x=1797426276; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mDoGiI6449La31Q7U6u3tEHgz8AnGy0kY572GwNA4XU=;
        b=C+A79OJCDECfWtAvaIN3/M4pgbEKk8/CNpdQGZDz1wyYhheSwXf/L9jUGZXSem5Nrj
         gKWAOqok+lWFN3zOoQq+V9zknowMHjzaVjhefpWImk9w+AtET4c/gTfZ52EAj6vqI2u9
         ruLGWcKfFFRbMHL2PZodf3QUmpfdXyUYS8Lyc7RBYDwxED96EQZH1Et2vqwB7u39tRzl
         Mr03Rb5lL8AkZX46PlI98qts7sjfCmRokziiSEyazbl5NhFHALx5DqmW2yBKyLUvmc8Q
         /RDUfYIIIknwMTQfdn71h82vEOQ9zEvAD4lklYlV3h7o8bAbWqoTPlQCEpiHNtzmACrv
         H7rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821476; x=1797426276;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mDoGiI6449La31Q7U6u3tEHgz8AnGy0kY572GwNA4XU=;
        b=HWQh4wI+4oDstToXsGOre7wW/U/xKf9Bnb671ZWnWVZo39pOEkxjkHFUXxdyVfbYxn
         xrsQlXEpgPknGfRdVGLhUnNix8SHRvu9ZuF/3j+vl9zLCjGW85F7OhuD0N4PUsgjEblG
         8aixSjxmgeZFLaKIWti3T6XfbqoRoqE6sojbVN2AlJk3+LmXLbn12ZpmlLLkhywGWdbo
         TVQkPxBJY3xUH93AESl8ZQj/WPJuvq5MH8SNP96EeR20YHTdx2BX1I/JkNp1eqFnaS3v
         X+uzGuzwr+7T9NOFU1DMQ887dtitDON7HWlBP31mG3emM/dOViLFTONzPbs9skZ7ZRdx
         LIFw==
X-Gm-Message-State: AB4q+uG6toSMazjQf8iGquKzqpzn22M3kq8TP1XLy0Rdk6uYlKPQaQzs
	eLJcbBPQ4Rq8uco4Se/MgXM6KQk60lQeni2D+8b6+BhZsFkoh6zxu/Ef4OJB2aozzGc4GvwMVcS
	dGHPgedcDUWQ4XuqDK8HGDmR/Tz6eGs/w0Hd5fNARqaDT6+ycUmxOlz0co6tEbbh+GGZH
X-Gm-Gg: AZFdTZdF+ijW8TfV1FuPg8pe+QJAqLNu7e+iBPLrCZjn1lpCKOLECTP9pptY11OvSJL
	2V8CfLxY4ajVKtMj0JBpx/7jOi40Nd+ua/V1KrNeizgFS1g2O3ItfG3WePDSFVOKPc2itcmPkYM
	fYxrkxVJR2PqN/VIvLrTRSMmnp4IpPh6BTFenfFchuuih2b8S3g2m3a1phfeKJOb61NT7eXFKrL
	PfO1hb+41eC8rqyjqcMlcfsxnBgzcfLgoyjiv7P6OqIDR3WCPxWegrhMR3Wa8zFiVkhIZOvs+u4
	1iyP7mxmbacHPFWThEUcJ4Z5AhUkJhYEOc4pBvtKVd1Kg8dv6tuaRa76WZBVr+zp7/rwWeZI8Oh
	PE9o5WWQ3ax/Y6XNi5UK2yuAmTxuNhgfp3TzEoUAgZZRL/F078ns6R/vavPbJMKX3qQQwiRr0Oh
	v8825XwOErUt3wZ1IpUR+4yTFXFL7yhcIhxCCB4S1+PRy52rPPZkrvDJoc23+E5pg=
X-Received: by 2002:a05:6122:310e:b0:5f0:495e:bafb with SMTP id 71dfb90a1353d-5f05327b5c8mr814827e0c.5.1796821476061;
        Wed, 09 Dec 2026 05:04:36 -0800 (PST)
X-Received: by 2002:a05:6122:310e:b0:5f0:495e:bafb with SMTP id 71dfb90a1353d-5f05327b5c8mr814767e0c.5.1796821475455;
        Wed, 09 Dec 2026 05:04:35 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm6309277f8f.52.2026.12.09.05.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:04:34 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:04:33 +0100
Subject: [PATCH] dmaengine: qcom: bam_dma: fix the descriptor FIFO free
 space calculation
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
Message-Id: <20261209-bam-fifo-space-v1-1-e1824b94424c@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOBRGWsC/x3MQQqAIBBA0avIrBtQi7CuEi2sxppFKgoRiHdPW
 r7F/wUyJaYMsyiQ6OHMwTeoTsB+WX8S8tEMWupRaTnhZm907ALmaHdC1w9GGjVoYxW0KCZy/P7
 DZa31A6F0z5NgAAAA
X-Change-ID: 20261209-bam-fifo-space-f348081428a1
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <andy.gross@linaro.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3431;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kkOAKYey4xVMGrHL23YY4mP/RPB5CeNlEct+neJexOs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGVHh2bQ+cI0S6cY1IbfPtZI0BFkedyUKroffJ
 o0Z+vR1IdWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlR4QAKCRAFnS7L/zaE
 w5YeD/9XDVRgZDAjb8oihaEbIrTH8+mgcRJ76VLDCWe6hH/EHsiliXXz/lPFuIwGSqbFGRZmpdW
 MZ2PpD3XdwJfoubqTBfrdnjud27NbDVnHE8/aVBX7fb4q+sZRFmVHjQnqgViq43WXrUGnnNJZkq
 Q5M6xlXLqhtfJsX7HMKS7zFj8lJW/OLBYYdVYtVeQswCIto/uUChxxjxc4ZpCVYky2YGoveeSfA
 tKlT+hmdbcQrl+d6Oqbn+K4myKVrHZBrzjCZJ/SgWr1Wn0+o7cpbnuRVwE/BCPaCfhPo7jz3vpw
 4cPc+Q5MYo0PIuN47FGNF2IoWP8UTk9fjyesszJ1liGwN7WW4xSpKIBOPsf8/UYCFRYXjbsNlDG
 zOq+6GUcjXW+4U7zSdeuZLFJEuzGwFlQRAgeWRek6wKCdq+7G4x8ji103OjLlGH2KaBknNlho6O
 N0ImlzX5Go1K9ccMhJ1sjHI/eRRB5hJX7Kw2L+aO1OjN0WIpusU7DuQTAkG5z3/dvI4/3hzqhF1
 R5l6Codr+Wt6G5bmkIIRH43h8NmdxIpYh7824S0y0vlMWVcj5nquOeB7rlUspnLNOhTmzkII9NH
 sm4tnfoZmObbY2mhQQbZ+oJ/wYrF8/3pXgjk2KTd+SJKoNs5v6qWTadFFSqFgOnQCqMfbLB73Xo
 M3fgwc7QAAWQ2yw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX7NnFLAsP0eK0
 pC41yATeZW2J1Vq4lxJn9kwagW4qm7nDT9NtI5wER6ViOTdnhHvB9Fs2ALzLNURkmuFARe+HwEK
 Fbd89CoXXKkvHRZqmyk4fWK4JAYDWzc=
X-Proofpoint-ORIG-GUID: fd8DevHMji7DXkIDPtdZBm7FdUL07sj0
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1951e5 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=UcollGsWbO2Aqz5q22wA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX+nImpQhVzmUk
 yVSna4dTAIYBcmGZcPSSluDekofHPAgyS2fuW5yofAIJdaZkfIFGRUfZJRMAEgmtb0CheIsKPio
 vJlGDgNWyhByIteCZ1cRdQZDWsbZgwdisNfl3ndZN/Hs73gePdHXMu/WjasPKs+fa7/R6jub33F
 dwKPy5GJ8S+1bEUOZsmCH3UVA4d5gnjONe+XJ4VzKQaLZC0Hy19jK6tHDeHXDs31YdpWpXqRFw4
 f0hlNwGImFdAR9Ar5bjI73TS4g53iAJB/YJLpIpPwPVcA8pCuDUmwLC/kN0tWdfzbv4zCR87a6F
 z6TMS9MfCv4bpQMZJaL/lawVD/k8PQbPrZLYCA+zwLDf4fn9KVMLxmHyHy7embzlCu9kkbiPhGw
 Tit7kKPWKHxR68OvW98sxt1aEP2b7ZeUtkcqzcrUEZDAOvIPbpGEQ/8wPW0AgKs//tUD9TvSg/T
 +XB4RgVCFw18ofEf5Bg==
X-Proofpoint-GUID: fd8DevHMji7DXkIDPtdZBm7FdUL07sj0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090048

The descriptor FIFO has MAX_DESCRIPTORS (4095) entries and the head and
tail indices wrap modulo MAX_DESCRIPTORS, but the free space is computed
with CIRC_SPACE() over a ring of MAX_DESCRIPTORS + 1 entries.

Whenever tail >= head this reports one free entry too many. With a full
FIFO the driver queues one more descriptor, the tail catches up with the
head and the hardware sees an empty FIFO, losing all pending descriptors.

The completion count had the same problem and was patched up by commit
f6034225442c ("dmaengine: qcom: bam_dma: Fix completed descriptors count").

Add helpers computing the count and the free space modulo MAX_DESCRIPTORS
and use them everywhere instead of the CIRC_*() macros.

Cc: stable@vger.kernel.org
Fixes: 6b4faeac05bc ("dmaengine: qcom-bam: Process multiple pending descriptors")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..528616689ad47743438b93401c8616387d9cc194 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -23,7 +23,6 @@
  * indication of where the hardware is currently working.
  */
 
-#include <linux/circ_buf.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/device.h>
@@ -371,8 +370,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 #define BAM_DESC_FIFO_SIZE	SZ_32K
 #define MAX_DESCRIPTORS (BAM_DESC_FIFO_SIZE / sizeof(struct bam_desc_hw) - 1)
 #define BAM_FIFO_SIZE	(SZ_32K - 8)
-#define IS_BUSY(chan)	(CIRC_SPACE(bchan->tail, bchan->head,\
-			 MAX_DESCRIPTORS + 1) == 0)
+#define IS_BUSY(chan)	(bam_fifo_space(chan) == 0)
 
 struct bam_chan {
 	struct virt_dma_chan vc;
@@ -407,6 +405,16 @@ static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
 	return container_of(common, struct bam_chan, vc.chan);
 }
 
+static inline u32 bam_fifo_cnt(u32 head, u32 tail)
+{
+	return (tail + MAX_DESCRIPTORS - head) % MAX_DESCRIPTORS;
+}
+
+static inline u32 bam_fifo_space(struct bam_chan *bchan)
+{
+	return MAX_DESCRIPTORS - 1 - bam_fifo_cnt(bchan->head, bchan->tail);
+}
+
 struct bam_device {
 	void __iomem *regs;
 	struct device *dev;
@@ -869,11 +877,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 				       P_SW_OFSTS_MASK;
 		offset /= sizeof(struct bam_desc_hw);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
-
-		if (offset < bchan->head)
-			avail--;
+		/* Number of descriptors processed by the hardware */
+		avail = bam_fifo_cnt(bchan->head, offset);
 
 		list_for_each_entry_safe(async_desc, tmp,
 					 &bchan->desc_list, desc_node) {
@@ -1060,8 +1065,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 			bam_apply_new_config(bchan, async_desc->dir);
 
 		desc = async_desc->curr_desc;
-		avail = CIRC_SPACE(bchan->tail, bchan->head,
-				   MAX_DESCRIPTORS + 1);
+		avail = bam_fifo_space(bchan);
 
 		if (async_desc->num_desc > avail)
 			async_desc->xfer_len = avail;

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-bam-fifo-space-f348081428a1

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

