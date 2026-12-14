Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228569;
	b=BxsalNMx2sRVypZXVaEEbF3TyZ9D2I7nT1ebsP+MKU+TMfDdxm3Nfg3SSiQwNnKncsRc
	 QcM9ASaOTui/+oPfJjyYIfkN25GOT/ICZ4Gw6YYkPombR+953dC4HXUdHbSmZbUzt5B/H
	 GoGVmcJcZvqs4SZs5zZA8Hp2j+BmBOGWfy0H77a8c8t8UVh0iY35mXbk3gbwmMoB+WJeS
	 3E69pv5AInSy2HiaqIIF9+RtQ0U+m1RcYM0oEwMUMWfoW3G7EAizZsKogSy+1VM0CSV7j
	 5eUQZI/k1EUutZkN+KicVKnXHPD1y0A4N3txgwoR0KYik7H7/VJjDd05lcT0XoKj87g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
	b=lzMLIAGtsO1hxBPRPDOZdad73piK33VwbPDm4zrF2QpZyTfbxuW/I5DtplP8D3OXveWp
	 HcTxRtFMkLyrEzDLzxfBb5GUZvmiJU2vBT7p+xAUJc0Lzc1cZzOCygjMAUISridSWwkez
	 z1LSDlyLK79qw+jpLJxUDAWVG31OXTW1pdn9gLXkQYEEr4zF0THLeVqrIit3YYf5zaNvO
	 aJxCQGifD24a5OLb2hwURdj2qXWO0XRpznXZGgofcsAiSL62at/NT/arD+5tj2T+5oPpj
	 CkKixNFqStPEAZ8VJgSitsof4Ypw8aUp/31zTL8JSnmJ8JZxAW/QU0ziVqRR8JNhAVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jxl5nE6V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJc7GgYO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52930606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52930606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jxl5nE6V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJc7GgYO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57hXO1946992
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:09:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+hse/7vKdqazkpShL6P3Ib
	+yeIpFSlzkDlKBXXRYfDw=; b=Jxl5nE6V4Uvea8/DUxAbiJ9QZvNayUBWTSSvud
	pVz+gyrpd+UdC3KN4PRNyPatJaHngeqcHwuXVKHPYX+GGS1SN0Wu5Tv3Vft3WQec
	svZCfzPYLTGY4NWsGswKGP7l3rp8028W6Ud0zu118noUH5xSTYBRZ2xAhveDwlN0
	gabrsqG5mvA//GtGjMPJOadJTqLd1iOKIgb5wNe5G2ZjaQHDt7a7HyJ2w4gN39FQ
	TzczcICS3bNPuCZtZZWmpsBQSr1GbqtYHuAKscMGszp/wbjIRwsRlrqo+3xb2isE
	VCEkda302dWnuaI5T5Ni7mUlqwDWV8lsv7JcBQ4AcekpuDvA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gr5hv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:09:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so4174264a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228566; x=1797833366; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
        b=aJc7GgYOhWUyEfI/wfNgtA2gv6iuLG5P9KO5hcy8heWRxfOYEzC8Fq7YfTZzgrDWxG
         QLA/PSW1xhosntkBtZ1YwgHvOTONYCS2X5lFlLv8yRJ9j7P3VwBX5J/0cQuLrblfs9Mr
         ABtpJ5bJaHtpEOnN0BFNIyqDH1SugZ6gRncE4F2jGo+3mGbI7mJSWAq4D37eLpy/Mxkh
         Mg3vGtYiAiglaRAoYfhJJEn5uK+bV2R6A/bSxqpflJ6VPBaq31BPTPy4QBAQGuRzszWW
         wxnqRrKUdWd0o+PLPzgPof7m85Pi6toeo70ybv5udOPJMy0VWWGGz9i1+MzwBuKN+YUl
         fW4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228566; x=1797833366;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+hse/7vKdqazkpShL6P3Ib+yeIpFSlzkDlKBXXRYfDw=;
        b=iTuPLrJHFPzlhIYj26u6Xm9nWT7BMrUr5vCj+cSfuzyzjf+K9fEz1EaBTyN8mk1luG
         tDbqdC/tII4hbG1cJJKf2h93oD5cEK57eR3xl6tQrNTmJcvenqZhmkruwicHdLcYQ1pk
         NhVkaXAJ5FW9JvALhIrk5MBemQEzcHLOPalCRpEqmtwdlJAjSt84xW+ZfVMfI6Xfs8QC
         8ZV14Pb4V9qmLLNzFkFB3VFtXd/NUL0pmh+gqmnFPmeumQJNJqyqwPuMgnshQopYPGE0
         kNC8w47xQ3c//R88xERt4lsZP/F4HNPV7BChDNy7KQpCtLp1GDxIvayst7ZUmmnJOH9s
         bFdQ==
X-Gm-Message-State: AB4q+uEMrj3jkVrZEViQI8u7EV/INXjNM9ZKrAdc6u8f7fS+Bnm6XnN0
	UEHOinAeJegtxdyWqA1V40f8Kfp9ypgTG3vsdNXZWRj1RYJc2MO0AbS0bi3E+74DMdGYZnP5H+Z
	PAL2h5G2+vpoUGHiMG6kYiEfeR3ZC6g6OOksn0mI2zQVIsUOeR7aKouRrBXHsCsa2WVEy
X-Gm-Gg: AZFdTZcFl44sQSgIGJ0g+ODnjZiD4v3TfXMr/B5+dg8s0F++74G4yZb0YOdw723efJh
	pj+cK+bn9XaHTpyqF6JmTJxBVDUhVi2IEWKyATQ40AqGuajDCYOMGLo8uSKwfqb6XcehfMTJ5Ay
	eok+UoFrprumBtYJ2YoBDLPKPnRNg0OmboIDa5ZwlsMqlh9Kg3lFptwft7AD4gF9nGsTKEBk3gC
	lCtp7xMz/IufE8xXkizwLr4MzRWEy5EVqn9UFY3cwthIWonDWzQvruKy4C6PvOazKRboFlx1O3g
	Fo1JU0cjEjyTExBLMPrZ9x1b99kOX7Dpl0/+5lE1ipE8nAbYrVF9Rzu6w3pzN8V4+2tJgGIf5SF
	LSeTimhGwibVa21phYpXaBMmJuFgtcuZqzu/HCIMdFz8132eDXKQLQrcvHkOmcZdVYeSpUIoYnf
	HiV6yloQjU
X-Received: by 2002:a17:90a:c2c7:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b8e9ff4703mr3915764a91.31.1797228565966;
        Sun, 13 Dec 2026 22:09:25 -0800 (PST)
X-Received: by 2002:a17:90a:c2c7:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b8e9ff4703mr3915742a91.31.1797228565494;
        Sun, 13 Dec 2026 22:09:25 -0800 (PST)
Received: from hu-parihar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm31829445ad.15.2026.12.13.22.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:09:24 -0800 (PST)
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
Subject: [PATCH 0/3] misc: fastrpc: enable SMMU context bank pooling on the
 CDSP
Date: Mon, 14 Dec 2026 11:39:07 +0530
Message-Id: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAASIH2sC/0WNTQ6DIBgFr0JYl0R+iparNC4QPyyNgAU0TYx3r
 9UmXU7y3syKMyQHGSu04gSLyy6GHegFYfPQYQDi+p0xq5ikjHKSXU+mGEcXBtLDAmOcPIRCblz
 ym9BUM8nw/p4SWPc+zPf25Dx3TzDlq/stErzmPVnO2b+o0NGjrCZe5wKJcCvEVfCmkdSq5Sh0O
 gMx0XtXFKqMtnXDraXc4nbbPjgIxZnZAAAA
X-Change-ID: 20261213-sid-pooling-development-936394a1a262
To: linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
        dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>,
        Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX4YTVYPqQu955
 ys3tJHqoPVWqpQTPen3CPNDzpubktBtIm8xW+RxDcux5TipNp4laYh+3wjmQjqf9+hk4ttYhJEn
 miYUI3Ej+0Z+1ITYAvTpUjkmBwBrn6Er/63wyyvQP3Rz1NpPyINP7q7XW32pu82peAqT85DYCjQ
 8XAWz8mC45hdwp6Omu0HLPYhKuOuojA2b1feMHEzwMjPe0K5St1nhNIhVt4FmuDpduS5T66gSq3
 6kcNZIFAZEMjzQyyq2up+4vs5G1yFOkH5cv3Jxpt6MMez30YT22abbAarAVuYCNS6AINhtzEGpf
 kIvKlh4c3kYaL/7ZvmLzg/WHXmCzIleJmqL6m86ja8OuO+wAH1FwyhyeDd4fiUdPKDK2cL0O/Yk
 /dLstBbMa2aM1JWSohVWBpf+BrC+DhDWKDCe/WChSdysAtjoL3+NR6Kly8iA3xCkZuEmLb3M5MX
 RPeTbeDWEcKD7rvDZQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXxL+Wrd+/05Dk
 zU1qn0pqaWcJjdP56pcFOnoBJQtbCdHUwkf5lWF3z7HV5IN6o7RsP+IiN2f+K8YWgGcLcV+fpMg
 BUdC+ncpORczAPtQYX5hC3RxRxHXDzM=
X-Proofpoint-ORIG-GUID: GadhizHoyp3s6wdb7RS-ZSj4nkrhgy96
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f8817 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=t0n6yPDzU1ZafJl3NcgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: GadhizHoyp3s6wdb7RS-ZSj4nkrhgy96
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140024

Today every FastRPC process on a channel gets one dedicated SMMU context
bank (CB) for its whole life, and a single process cannot map more than
one CB's address space. On the CDSP, the number of CBs is small enough
that a handful of unsigned-PD clients can exhaust them: open() then
fails with -EBUSY for anyone else, even though most of those clients
never need a CB of their own.

This series lets a channel share a pool of CBs across unsigned PDs
instead of giving each one a dedicated CB, when the firmware supports
it. Nothing changes unless the CDSP reports the security attribute the
pooled path depends on, so channels without that firmware keep today's
one-CB-per-process behaviour.

 1. allocate the session at attach and create, not at open:
    moves session (and client_id) allocation from open() to the INIT
    ioctls (attach/create), where the type of PD is actually known.
    This alone changes no observable behaviour; it just prepares for a
    session that depends on the PD type.

 2. add the pooled session:
    introduces the pooled session itself and the per-CB role (dedicated
    vs. pooled), and routes unsigned-PD attach/create through it when
    active. No CB is marked pooled yet, so this is also a no-op by
    itself.

 3. enable SID pooling on the CDSP:
    turns pooling on for the CDSP, once per channel at probe time, when
    the DSP reports ROOTPD_RPC_HEAP_SUPPORT and enough CBs are free
    after the reserved ones. Three CBs stay reserved for the root PD and
    signed PDs; the rest are pooled for unsigned PDs.

All three patches depend on the probe-time DSP capability query introduced 
by Anandu's "query the dsp capabilities during probe time" /
"expose unsigned PD node for compute-capable ADSP" series:
Link: https://lore.kernel.org/all/20261212-master-v2-0-b839181438ec@oss.qualcomm.com/

Signed-off-by: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
---
Abhinav Parihar (3):
      misc: fastrpc: allocate the session at attach and create, not at open
      misc: fastrpc: add the pooled session
      misc: fastrpc: enable SID pooling on the CDSP

 drivers/misc/fastrpc.c | 791 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 686 insertions(+), 105 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261213-sid-pooling-development-936394a1a262
prerequisite-change-id: 20261127-master-3f445438861f:v2
prerequisite-patch-id: cc1d24d7b319b14e497ecaab1578873409dc3e4a
prerequisite-patch-id: 863a410e72e11194f3f3fb0d739d686fd90a0466

Best regards,
--  
Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>

