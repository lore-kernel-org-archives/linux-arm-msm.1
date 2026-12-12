Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034089;
	b=ChjDvH+Q13l1PbpRv9bCCrHE2UadqadGWQDWYC93iznlpHI9a0CTPbSINxqbhioUql/4
	 wdkwqBI+mjtesRiY1xnZejXi3PwUCgWT2iQhQ07gzi0QHqNEVtzzT4BCfVzrNa+VNg/U8
	 q0Ghiu6fZqLz44136VXeBtImOCpRg7norne+/BfcfJw0SF6q/genJLxP7RcEIzhxzeUHb
	 ICFyHg7Gg6AxD9qRBUi+h6MSpnAwcmvAR8tmrDh+8UCaA4zYJlD5sF/MHwgdV55TaJaik
	 jSqP9q8OBCxWEMtQEBT0SPbQDQB9UxmdyfZFFksnO2aQu8om5DSwkbBw0IzWTRqFv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
	b=bhdsnJhJVXZGMKojQ8STaxUC4doKFe3bSaHY+cJNOxzGeaM0/ZxMczY+sudfT0Pn6fJ4
	 aPOKCKKpkiyw1iljvFi0/48y8JBROQy35/3Vaw4RkXze+EDIgx+BRCwCd8v5hibTDoUU8
	 wktqc3N/nS3sKA8Tsjclyr7zbFQATy2Nt4OTlRcSstBIRiVbZq7eK3BQrbFDFJe4yKw/o
	 LcRvGyytNW+Nqa9e/RmtdqsxgANd02pkWEa7lR1PazllavmbVmIuFqyPGKn6yun6Uv6uB
	 ClYj/rMQyURNE0Zn5LF5lKpKJZo4oNmQHtoNaY0lzgJhT+7SH0isuJ63kaWPI5pqQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpiBPlt0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLN1Uwry;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D9E606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 00:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpiBPlt0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLN1Uwry
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC03W8r1818030
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 00:08:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=; b=EpiBPlt0I4O7F0w4
	kIfeoVuPtRppKx5RWne04IaUP63Lf5DvAsjABhapOkn1hBmkQSNDqQk422BP0wY7
	HlioCrSikxv6BuwA1bjD6r6Kz+NnuNtlG0Jajg/g2nj9nVMnKTPgHKdYkUislSpO
	VRh84A/PESc5RrRaTgR+dvhIxyUIA1K7A1T+5mpoaT37EHDr695iVzpuI4YsEduv
	zV3buTxE3A57u49hQ0uOg3IKaX91lgb+GhIXGm6CVd3a9wQK8rJhTuHJaXde6m6K
	NsKBJ3OfuyjiTC5VTO+ttKHPpMEUac9wwwngNloPxMriMI6uK+v2A045+irss+Kt
	SZGezg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv40cg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 00:08:07 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db39149cc5so462189137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797034087; x=1797638887; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
        b=XLN1UwrywNjEEdnvS1cAzrz7olFOc6BYJ+5KybJdZz20krEUYMHobtwWGRaq6QKexi
         j9+n3TghKtHQffm5/O83hv6el+fC5UfFy7oM+idp40B6aHWxQy1AK3K8KertOpBCh5Bb
         TkI0I/As4oLjGPcETbA3CFTpubuMyKWHbxbBLbVWthW5tIgWWycvkAn02GY69MpkburS
         sDC1GqBtoq/lOYGWojc6qy6YCLkpws+gf5csGLqJIeG6b/pZHqQsy78GdswCXGvs9b7p
         FDsIihQtqb2815edqwlGpmcyD5FcyNy7BWSwdbkzMwhZZG5h/+140IlbeA6K2teR7Bro
         A+pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034087; x=1797638887;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkYGP8pWOTD6grgV3Sa6EyPrUKEIUO2Zdw6RDkL1bWg=;
        b=stPEvr9uawe1UBM8XIuoZOS5YOpAyWv9XUzjRCv5tabnN/D5o8RyUmWkSsEjsdBYh4
         2hnGXN06mZv9pmkwMJV7Qr6UKI6pm8CW3bW3BUToF74c7k4zVIQrr5v6Zihkj/FfuQ46
         LWCMFGrz6H13Rt1p6xnyYnYkGJrrUh8IpjSo9spxso88U03fd+4lAPFtYFSrXfFMQQyj
         Y6oP7rTuuT0ycivZdBBIvisovGNioxgt/WgPJeAcd1ygwfZ/+7RtrUHNRJU4oz256hZo
         u+So5QzhOIquVW0YVSRHAQYQf5+JDOnZBGHIXGLAtDA2XsiHtP3HTG9e0awUwWz4+QbA
         lfmg==
X-Forwarded-Encrypted: i=1; AL+hErF+wmP8prLZcruaHiucR/9HGl8v32/BhZUDJXGuJIhuDN0YfD1QdnAHJzOigulFTyn/EtZ7CuggCZFVwF0S@vger.kernel.org
X-Gm-Message-State: AB4q+uH9tJK0AhXqVUmBw/3jFO7DvarP4iNkNJonq18PW2rs8OEzZlVe
	gaKa7H3QQnUGnwI+BsaGqzdFGesNHyDv5kwqUfHmcpNCthBDbByIuzc4rsx3MJ0zl21Az94+vue
	GhHK354+slFday2VqbxoFhgVAwHprlTfjI5sGNhaqDWT83ur2hAEOD3CSz9TzmpgoBL2o
X-Gm-Gg: AZFdTZc1mdH2eswtEQOoKjXke49JWujuoVU6BGKLtuWktA1a407y9evpCBRJyxqLkdK
	Qeq1hiJscXgyasIy1Jx6xfh2DFy1hfPfxrI6Kuc8FvNNr+trZVdq5qm6tg08f85t/SKdJezeiDo
	DQjBtAuG2YNWNpP52sBhNs+wG11FSa1nHXKL81G3yKOiNHMcWkmIpOnFVSMCDpBtdRHHVFtXTGn
	gTkt3EPG0WH4eq9WwY7wrWXH4r7qB0LdJ5KNZcWfwHo1F+s553K8xDa0jKvxKPwxEFqEBGkfC4C
	HuDrlqJElt4gCtA6pw9gTF2xG7TCGTW4eoPE3+LqJQM7+DrMqf/FkCZuMRGfBdG6zZj6rD1o80B
	7ESMLsygBXvTptSAv8qvtUmjWAjpgigXLLYNY4HQ8XOcZPytZrlWLuCEj84V1YdF+W0P1uJqIsa
	eWh/3aXii6Fj9NVx+5aH66mIgmTxcQbNQQxYVl9l3Rnyuq06FWQHiNRh46Q3pn0+1n0Hi7hMhK0
	q+tksI=
X-Received: by 2002:a05:6102:3f48:b0:7b3:6079:1900 with SMTP id ada2fe7eead31-7db88eda17amr180950137.37.1797034086427;
        Fri, 11 Dec 2026 16:08:06 -0800 (PST)
X-Received: by 2002:a05:6102:3f48:b0:7b3:6079:1900 with SMTP id ada2fe7eead31-7db88eda17amr180932137.37.1797034085832;
        Fri, 11 Dec 2026 16:08:05 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm7583003f8f.8.2026.12.11.16.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:08:04 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:01 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH 4/6] misc: fastrpc: drop the DSP-response reference on
 channel removal
Message-ID: <axyQYbfWVx151vjy@tern>
References: <20261127104354.8452-1-srini@kernel.org>
 <20261127104354.8452-5-srini@kernel.org>
 <axxy2eHhgMi4rvXo@tern>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axxy2eHhgMi4rvXo@tern>
X-Proofpoint-GUID: 9OzxxtB-IMLLBFjpeoqj45NOd-R-Kdxp
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c9067 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pcS0oAfsE_kTHUiaPMwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX6keA/80mzpwH
 kxooa5du/qomp4HpEDIIG7SeUDYMQN8K58G94Au3cQUyfP5RxutD29G6BJWI00bK7WEeR2XxI8j
 eV81aGAQK1MRvBaqH0pSfYkmqkDUhWkYgj3Ws2tZy4ZCdDXGbM8Br2NJtwlQNxYsWI7QYXxl0lb
 vl0+fNUEXGIapkuAfR9x5Iz7QOPVbsBOSoeGQ169brjGXB6gviMviLwKq2bTEoHtD2a/m4TKyfn
 N+1tQUqvPpHKx1JShPR8GCOyAbtJZ6sVui9/LH5f9C/dSiChM4WczxuOkIji2luPIxLaz6Cz9ng
 QmMfKIP9KMGrrwV88O4RlV85zFl1m+zqDBouOYnhWA+9swUD0kiOCNKjwb6SS1EdearbYG4bJlY
 K/U/Ocoxwuq2iNNoGMj9ZUIK5aAqPqZeDwhMt2uDZN/Zbmgpaxi4nIJsWjMMQ56TI2iFZcf3eiY
 sdjyxQg/6rQk1yBASow==
X-Proofpoint-ORIG-GUID: 9OzxxtB-IMLLBFjpeoqj45NOd-R-Kdxp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfXx3qj+DOyzbCb
 IaU9C4DplWhMAcmnUIotonNzTihGBr6GPhajSf71OH8Z7sCAqtt5AIEcelyMxnzAIsuJn6wG0Or
 PKFO7aQNmIAK/Co1B2jV9Q7nZGPKdcI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110095

On Fri, Dec 11, 2026 at 11:07:34PM +0100, Loïc Minier wrote:
> I don't know yet why the put makes the ADSP restart hit a NoC error.

It seems it was due to timing: fastrpc_rpmsg_remove() runs from
rproc_stop_subdevices(), before rproc->ops->stop() powers the DSP off.
In my test, a recovery started from remoteproc debugfs "crash", the
ADSP is still running at that point, as it would be for an orderly
stop. With this patch, the put it schedules frees the in-flight
contexts, and unmaps their maps and buffers, while the ADSP can still
access them. Before this patch they leaked and stayed mapped, which is
why dropping the put avoided the NoC error.

kprobe trace of one recovery, on v7.4-rc6 with 7b982a5e39b1,
81b3908cf7b9, 112dc91edd51, 85f055e32e9f, 367972113065, e8ac43ce9e5e,
this patch and Shawn's "misc: fastrpc: Keep compute-cb devices across
channel removal" [1] (ftrace timestamps, in seconds):

  59.639268  fastrpc_rpmsg_remove()
  59.639476  qcom_scm_assign_mem(addr=0xff400000, size=0x800000), remote heap back to HLOS
  59.639496  fastrpc_context_free() x3, fastrpc_free_map() x3, until 59.657995
  59.886331  qcom_pas_stop()
  59.938402  qcom_scm_pas_shutdown() returns 0
  59.941822  remoteproc remoteproc1: stopped remote processor adsp

So the contexts are freed 250-300 ms before the ADSP is shut down.

Deferring the put until QCOM_SSR_AFTER_SHUTDOWN, which
rproc_unprepare_subdevices() sends after ops->stop(), keeps the leak
fix and avoids the failure. On the same stack, with the diff below:

  without the diff:  0/2 boots pass, ADSP offline after a NoC error
  with the diff:     8/8 boots pass, 80/80 recoveries, no NoC error

and every recovery released 2 to 5 deferred contexts. The trace now
reads:

  60.010922  fastrpc_rpmsg_remove()
  60.011681  qcom_scm_assign_mem(addr=0xff400000, size=0x800000)
  60.199033  qcom_pas_stop()
  60.249821  qcom_scm_pas_shutdown() returns 0
  60.251474  QCOM_SSR_AFTER_SHUTDOWN
  60.251509  fastrpc_context_free() x3, fastrpc_free_map() x3
  60.253206  remoteproc remoteproc1: stopped remote processor adsp

The diff is only to support this explanation, not for merging: contexts
stay deferred if the channel goes away without an SSR (e.g. driver
unbind), it doesn't address the race sashiko-bot reported on v4 [2], and
it's based on the stack above, so it predates "misc: fastrpc: make
put_work scheduling lock-free" and doesn't cover the interrupted list
that 28b1f55cba43 added. I hope it helps with reworking this patch
rather than reverting it.

The remote heap is handed back to HLOS by fastrpc_rpmsg_remove() at
the same early point, which looks like the same ordering problem,
although it didn't cause failures in my runs.

Shawn, this also fits why your patch fixes the resets on v7.4-rc6:
there, fastrpc_rpmsg_remove() destroys the compute-cb devices, and
with them their IOMMU domains, at that same point.

[1] https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/
[2] https://lore.kernel.org/all/sashiko-outbox-218551@kernel.org/

Thanks,
- Loïc

---
diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b4b5b3d56bfe..da45272cb21d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -28,6 +28,7 @@
 #include <linux/bitops.h>
 #include <linux/compiler.h>
 #include <linux/iopoll.h>
+#include <linux/remoteproc/qcom_rproc.h>
 
 #define ADSP_DOMAIN_ID (0)
 #define MDSP_DOMAIN_ID (1)
@@ -281,6 +282,8 @@ struct fastrpc_invoke_ctx {
 	struct list_head node; /* list of ctxs */
 	struct completion work;
 	struct work_struct put_work;
+	/* on fastrpc_ssr[].ctxs while its put waits for the DSP to stop */
+	struct list_head deferred_node;
 	struct fastrpc_msg msg;
 	struct fastrpc_user *fl;
 	union fastrpc_remote_arg *rpra;
@@ -737,6 +740,7 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 	ctx->cctx = cctx;
 	init_completion(&ctx->work);
 	INIT_WORK(&ctx->put_work, fastrpc_context_put_wq);
+	INIT_LIST_HEAD(&ctx->deferred_node);
 
 	spin_lock(&user->lock);
 	list_add_tail(&ctx->node, &user->pending);
@@ -2582,6 +2586,105 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				  cctx->vmperms, cctx->vmcount);
 }
 
+/*
+ * Per-domain SSR notifier. fastrpc_rpmsg_remove() runs from
+ * rproc_stop_subdevices(), before the remote processor is powered off, so
+ * the DSP may still be using the buffers and maps of the contexts that were
+ * in flight. Defer the put that frees them until QCOM_SSR_AFTER_SHUTDOWN.
+ */
+#define FASTRPC_SSR_DOMAINS	(GDSP_DOMAIN_ID + 1)
+
+static struct fastrpc_ssr {
+	struct notifier_block nb;
+	void *handle;
+	spinlock_t lock;
+	struct list_head ctxs;
+} fastrpc_ssr[FASTRPC_SSR_DOMAINS];
+static DEFINE_MUTEX(fastrpc_ssr_mutex);
+
+static const char *fastrpc_ssr_name(int domain_id)
+{
+	switch (domain_id) {
+	case ADSP_DOMAIN_ID:
+		return "lpass";
+	case CDSP_DOMAIN_ID:
+		return "cdsp";
+	case MDSP_DOMAIN_ID:
+		return "mpss";
+	case SDSP_DOMAIN_ID:
+		return "dsps";
+	default:
+		return NULL;
+	}
+}
+
+static int fastrpc_ssr_notify(struct notifier_block *nb, unsigned long event,
+			      void *data)
+{
+	struct fastrpc_ssr *ssr = container_of(nb, struct fastrpc_ssr, nb);
+	struct qcom_ssr_notify_data *notify = data;
+	struct fastrpc_invoke_ctx *ctx, *n;
+	unsigned long flags;
+	LIST_HEAD(ctxs);
+	int count = 0;
+
+	if (event != QCOM_SSR_AFTER_SHUTDOWN)
+		return NOTIFY_DONE;
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_splice_init(&ssr->ctxs, &ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+
+	list_for_each_entry_safe(ctx, n, &ctxs, deferred_node) {
+		list_del_init(&ctx->deferred_node);
+		schedule_work(&ctx->put_work);
+		count++;
+	}
+	pr_info("fastrpc: %s shut down, released %d deferred contexts\n",
+		notify->name, count);
+
+	return NOTIFY_OK;
+}
+
+static void fastrpc_ssr_register(int domain_id)
+{
+	struct fastrpc_ssr *ssr = &fastrpc_ssr[domain_id];
+	const char *name = fastrpc_ssr_name(domain_id);
+	void *handle;
+
+	if (!name)
+		return;
+
+	mutex_lock(&fastrpc_ssr_mutex);
+	if (!ssr->handle) {
+		ssr->nb.notifier_call = fastrpc_ssr_notify;
+		handle = qcom_register_ssr_notifier(name, &ssr->nb);
+		if (IS_ERR(handle))
+			pr_warn("fastrpc: no SSR notifier for %s: %ld\n", name,
+				PTR_ERR(handle));
+		else
+			ssr->handle = handle;
+	}
+	mutex_unlock(&fastrpc_ssr_mutex);
+}
+
+/* Drop the DSP-response reference of @ctx once its DSP has stopped */
+static void fastrpc_context_put_after_shutdown(struct fastrpc_channel_ctx *cctx,
+					       struct fastrpc_invoke_ctx *ctx)
+{
+	struct fastrpc_ssr *ssr = &fastrpc_ssr[cctx->domain_id];
+	unsigned long flags;
+
+	if (!ssr->handle) {
+		schedule_work(&ctx->put_work);
+		return;
+	}
+
+	spin_lock_irqsave(&ssr->lock, flags);
+	list_add_tail(&ctx->deferred_node, &ssr->ctxs);
+	spin_unlock_irqrestore(&ssr->lock, flags);
+}
+
 static void fastrpc_notify_users(struct fastrpc_user *user)
 {
 	struct fastrpc_invoke_ctx *ctx;
@@ -2594,9 +2697,10 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 		 * fastrpc_invoke_send() took a second reference for the
 		 * DSP response that will now never arrive since the
 		 * channel is gone; schedule the matching put the same
-		 * way a real response would via fastrpc_rpmsg_callback().
+		 * way a real response would via fastrpc_rpmsg_callback(),
+		 * but only once the DSP has stopped.
 		 */
-		schedule_work(&ctx->put_work);
+		fastrpc_context_put_after_shutdown(user->cctx, ctx);
 	}
 	spin_unlock(&user->lock);
 }
@@ -2670,6 +2774,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
+	fastrpc_ssr_register(domain_id);
 	data->rpdev = rpdev;
 	dev_set_drvdata(&rpdev->dev, data);
 
@@ -2881,13 +2986,26 @@ static struct rpmsg_driver fastrpc_driver = {
 
 static int __init fastrpc_init(void)
 {
+	int i;
+
+	for (i = 0; i < FASTRPC_SSR_DOMAINS; i++) {
+		spin_lock_init(&fastrpc_ssr[i].lock);
+		INIT_LIST_HEAD(&fastrpc_ssr[i].ctxs);
+	}
+
 	return register_rpmsg_driver(&fastrpc_driver);
 }
 module_init(fastrpc_init);
 
 static void __exit fastrpc_exit(void)
 {
+	int i;
+
 	unregister_rpmsg_driver(&fastrpc_driver);
+	for (i = 0; i < FASTRPC_SSR_DOMAINS; i++)
+		if (fastrpc_ssr[i].handle)
+			qcom_unregister_ssr_notifier(fastrpc_ssr[i].handle,
+						     &fastrpc_ssr[i].nb);
 	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
 	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
 }
