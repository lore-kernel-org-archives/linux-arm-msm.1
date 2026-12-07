Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657532;
	b=GgrJtrT4w3L9Iv8/bWGY/4Ok8aCTBZVVZwyxdoXmUG+IRed7QIgi9iIm43MouKFEKdcR
	 h3LtUq/SPEcpvf4KNoEfDlhgjiRPNqcGun0pvk/1asg/WFewCD3BInTInNqGfoJOlmnr7
	 QmG0F0ANraiCQIbXhe6Ol2ACEO28wzWTUYwWvSNWo/LME1RC/PgZTglNKOmC4dFkGV8BZ
	 2o2P9LmfaHlJC6Xql7srJl4UIfXEf4CAD3l2r1xsKb67onMb5BNrhmwG7j7tc/WI8f3OU
	 JwrAn/j3799Sg4Pz5c+DDeXB4hUKiQJMyWeof5VBa/3sg+yCj4zprubJ+ziTGd+M6QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657532;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Bn5RzuCRG1RUuRnF6MV7FXlGSpMgcf7Iwmmk1ShtMS4=;
	b=Ui0tnxFJawJ1Z0aBu2ipBd4tVkhMwWPhzlgHmfQaTnQQJZvalJmCR/pdQLGWEyuZRwZe
	 tObSjdeHO1ogT+5h/BC0+er9k2CfVE5rDh9X6ugCY3giIOQfm4ecI2i3Be5JJuafnFKcd
	 7qly2/nV6Q+3ESAQvg7wdaeSsWwSV9ols1dcItUKg6MvmjqtPNJhm35bFpFXtbqWuGPjd
	 7GdtnQzvc5y7ArfmxwhxQNMYjWak1sDA8Lnt7MdNfEZkKgbVv0U77woGvaEnNK/62gtAv
	 /bZrUt+LmAlT8KmKLv6apEom8+wnAilB1bKKVjNU65saUkrNlLOQf5qQkyiMUv8VQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNepYZQJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqi2u9YP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3B8606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF3B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dNepYZQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqi2u9YP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVB6g3080002
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Bn5RzuCRG1RUuRnF6MV7FX
	lGSpMgcf7Iwmmk1ShtMS4=; b=dNepYZQJ3r9bfylRDtIdTVBTG6JuUX/AtJNFgs
	iAYBJIplps6D5ckSh9UtWcm01DMzygmc6AAg7hI9/GZS7nnIbYdlRaEyWKnGyeZG
	BC7LmA/a3VS+iMbYe2lKZjUFCezX/1BSA80A62KW7wrGUgyAgiP8r5vIeUK9DR8R
	bU9tOdHjLELcOEcJQMZ0ZrZxnaX4Viqc3Kw/kgG4Ny+SVKU7Ij3YXmwmtLJ1EEDq
	VTaFMX0FfkbZSh3AFH5krfeieKP/aKXL32csRMHBf503jUiSO7Qxr9x6cE9lzsMw
	o74tM+doDGQPLrmoDBwXIic7drWzj91d1wGkP8oY0ceHGYyg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0teh4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a7d3639f5so545869485a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657527; x=1797262327; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bn5RzuCRG1RUuRnF6MV7FXlGSpMgcf7Iwmmk1ShtMS4=;
        b=bqi2u9YP/1SCrANxlbeOvCrRLWOrGiI1Mefa9ZKQpMa4rb7BLCtAkmp9A7RsAQdFfo
         eIO6BTKdsxFiZ48r8wOi7tm68TBNZuchizqjsI7btpkSKFd9B27RxLiMTtknif0Ta8Ta
         pciO1N5+FhrNiaOBHhV+l2JwaOSBNayXumRb4ZN10WAZByWRWDYdmfmYAKSHtfl27/vX
         SBS0ArztIEdurj/f+jfUgjH3V7niJZ2EqKOzhtHahrLbYvoAeAH40gj0T+/6zx/i1bB+
         UyH/XSKZMLG8RrRWbtUD5z0LuFwbkrQt6RA87yh1Ve9I018dQWsz4yAbI4G9tPeSWZYA
         upSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657527; x=1797262327;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bn5RzuCRG1RUuRnF6MV7FXlGSpMgcf7Iwmmk1ShtMS4=;
        b=jgy83yn4w7fL0fjYQgDeAN4LgjXk7QRDeM2CzPm/ZKzWCAeNssN2vo38N8ZHMwFguF
         Xwb7Igs9YHMA/k3hMYhi+T2Kk80lRn+xh5dBsJJBq6+CnNMppq75ow8xOLpxkIKoetKH
         NHqbct6W1ikrJfuzGtlH5MqUgye/NbpdR+CUmBfojK8KmpqfROIgvWYCMJsqyVTYhSgE
         7QDl0L+8a4Rk/L2EyirDvEp59WF86+7rxrxBUrGlR9QDQ9+UuoE7EJ3s6tH5hIBToxHq
         uqxTmr79m80YXCQELY4GF8FbS0Dja90y+DG5QApkATntasxySnEtmvnBWevhh9raCzkJ
         Q6OA==
X-Forwarded-Encrypted: i=1; AL+hErG0Gbe752k0430OulRC+d1ksS+Lz4Dc1i1olkJYU+R28FeZqhOF4gmnNX2K2oxCndhbTy9sBMpLCT8GJoQR@vger.kernel.org
X-Gm-Message-State: APuU4Z+5niqnxJRjexZLUSjF6tMyALjZzZZW2Al1Q1Nwt3rgougiwVlc
	LLaUu80IvR5hfomI++8oj0bwWN+Cve1+cSoYNFGLVdw6RACPKG+w60V10DxwyoRJxwqgS/3PHr2
	/ClcVGs0lE0rxnR9WHJCdBaBtQAfB8Rp/joAavroNcQ+4oAMAM5hsJpFb0dhC18heocxxi9zPve
	ElLdU=
X-Gm-Gg: AZFdTZeEgnBKrwnQCgHPry0/VxZV2U8IyBiVsKDhI7Edoh/y5VAlk1qUZvVPpvdY6V6
	SbsD0gFMZDFfcTifjs+Vp/zjGc5nOJDWchqBxu9vvt5ZEsZW6mCdFJ+e4P788gC5kB2G1JFoiIP
	+Hi/llCKgpAX37VsSDepLsIrguklC81wEg7IyCO52oolh0fVyT0Np/rso/SPoZPyHIs+XXnSDUY
	1EBcTlzgz43fKgosWQ7gn4Psa0a4vtL8hs7MSRl0eIVMyYiuzpJaBqmDGnXWqy0LaXKWQ7MGcTf
	BAZSHPWl8u9PWaXa/SPWrsnvjs1TD5IVLFRyKCY/jEEXCeMto9VD8F8c90nW0wR5HghO3bgz5YQ
	rqKbvkI/JA2HNumv3TMNf6VbYPyREVAohtJArj7QM+HuYEjN5k48ad8ujfzXLkQ0N5bj6JSdm+B
	zxvGv3Asw30/ISdMgvReGfH6cywcwVQZKfwUiWaD/ulawbKmMo+XfTXF9IwJDTE3uiwhGhCpjpk
	Yxj5QqJmQXwRmk1h9n1WYdRL1o6
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-94a82f34b33mr1560891485a.69.1796657526567;
        Mon, 07 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:949:8106:3ee3 with SMTP id af79cd13be357-94a82f34b33mr1560882985a.69.1796657525851;
        Mon, 07 Dec 2026 07:32:05 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:05 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v7 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Mon, 07 Dec 2026 16:32:02 +0100
Message-Id: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHLRFmsC/3XQy27DIBAF0F+JWJcIhochq/5H1QWPSYNUxwkkq
 FXkfy9xpeJFvUG6ozkXaR6kYE5YyGH3IBlrKmk6tzC87Eg4ufMH0hRbJsBAMwuWhpBoGi/UeCe
 MFMxaCaRtXzIe09fS9Pb+mzNe763w1oenVG5T/l5+q/w5XYo5Y/KvuHLKKMAQOQQvDdjXqZT99
 e4+wzSO+/aQZ1WFFeeic2hcm0EI0F5KJza4WHPduWhcIQ4YODru+AaXnXPWr1Jl4zIGyayKkSn
 Y4GrFBetcNR7BBWP5EXzQG1x3DuvT6cY9Rj0oZYPW7h8+z/MPzZyxP/UBAAA=
X-Change-ID: 20260929-cci-imp-8ba384309942
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX4M6W0EA5rHBi
 unshxBdC08bKvwYJeMBk8gZTmZPXoiHKBUtOpp7gO+Idhxa2Xn+bfF/fMa+i4I9BdOSrgK8MVkn
 81MX7r4mecnYDhii8UheWWvRKcDPlAzgZDQGh0kbreBzXLKoqUfxdGWoXIDnUgUnKhblGt0lYiY
 +uby9vHXzlRnEPiv5RTY4gQRMxwf6ctlt4Y37zOrFVupKm8oHlzKUFW214MXLRSyLyrkLevajhd
 o40kGE07Qz5lYJTjqDr+nfQS07160yLt6uclojKm5V0Li6rqyPXA8Z31X/kLgNPXm46C1DE2Ei7
 VeRiQjS6IEQVdHMUWRcQJU5is8zs4qhML9SA6/+J/EgJOPez5t47sz6CZYA8irErH+EnMmJ9Ymu
 ccamEUfwBMivm86JUY8LpwJsWOmW2UW2W2gVoaO0qYCfJALRWsJ4iY4V8MhzDg6SqMbJ4/GnOWW
 vFm8pt48j1srZxPUfGw==
X-Proofpoint-ORIG-GUID: nNqG61VCnW8bNOH0OO6CctD-Pt2GCMTJ
X-Proofpoint-GUID: nNqG61VCnW8bNOH0OO6CctD-Pt2GCMTJ
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16d177 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=GQuO4nXGF47daB6XxCwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX0aqfvsc8p6qT
 Ct9qUgDhck8JlAKaMDxkMiEkmv29c89DcyYz3tCfGz5UKnPtkEaq114eyvpRSnRchvfw762Yy+H
 QkqzPbSi8NmH5Cu1SDqyNX3BWKza+GA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

Improves the Qualcomm CCI I2C driver read/write in different ways:

- Capabilities (queue sizes, max transfer lengths, supported I2C mode)
  are currently hardcoded per DT compatible string in a handful of
  cci_data instances. Replace the static per-compatible structs with a
  single version-sorted capability catalog resolved at runtime from
  CCI_HW_VERSION.

- The driver only supported single-command writes, capped at 11 bytes
  regardless of how much space the command queue actually has. Factor
  out the write-command queueing into a reusable helper and then add
  burst-write support, chunking longer writes across the whole queue
  instead of a single command's payload.

- The FIFO read path hardcoded a fixed 12-byte limit unrelated to the
  actual per-revision FIFO size, with a special-cased drain loop.
  Simplify the FIFO read/drain loop and derive the read-side limits
  from each revision's FIFO size.

- Add burst-read support using threshold interrupts, allowing reads of
  arbitrary size by draining the FIFO incrementally during the transfer.

Also add overflow and underflow IRQ reporting, as queue/fifo limits are
now derived from the hardware capabilities and exercised more
aggressively.

Unbounded writes, which refill the command queue while the transfer is
still in flight and so lift the queue-depth limit on the write side,
build on this series and will be posted separately.

Reads up to 4 KiB and writes up to the full command queue depth (451
bytes on this part) were exercised on an imx219 behind CCI v1.8
(128-word queue, 400 kHz).

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v7:
- Burst read: always wait for RD_DONE before returning, so a delayed
  RD_DONE cannot complete the next transfer early (Konrad on v3, Sashiko)
- Burst read: drop rst_done and the error-exit reset wait added in v5,
  RST_DONE_ACK is core-wide and cannot track a per-master reset; the
  series no longer adds any reset handling of its own (Sashiko)
- Burst read: fix the shared IRQ state handling, sample status/rd_done
  under irq_lock with a barrier before draining the FIFO, clear the
  per-transfer state after the queue validation, and zero CCI_IRQ_CLEAR_0
  before strobing the global clear command (Sashiko)
- Signal each master at most once per interrupt and only after its state
  has been updated, and take irq_lock for the CCI_IRQ_MASK_1 write in
  cci_init() (Sashiko)
- Set the error status in a single assignment instead of overwriting -EIO
  with -ENXIO (Sashiko)
- Link to v6: https://lore.kernel.org/r/20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com

Changes in v6:
- Rebase onto i2c/i2c-next, the patches themselves are unchanged. v5 was
  generated on top of two local runtime PM fixes that were not posted,
  so its base-commit could not be resolved and 3/7 did not apply (Konrad)
- Link to v5: https://lore.kernel.org/r/20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com

Changes in v5:
- Detect the hardware capabilities before requesting the interrupt,
  cci_isr() dereferences cci->data and can run as soon as the handler is
  registered (Sashiko)
- Burst write: give a transfer its own 500 ms timeout, the fixed 100 ms
  budget is shorter than the ~337 ms of wire time a maximum-size burst
  needs at 100 kHz (Sashiko)
- Burst read: strobe CCI_IRQ_GLOBAL_CLEAR_CMD after staging the clear of
  a stale threshold event, the clear never took effect without it
  (Sashiko)
- Burst read: extend the spinlock to the whole interrupt acknowledge
  sequence, which both masters share, and mask the one-shot threshold
  from the handler itself rather than from a second clear and strobe
  (Sashiko)
- Burst read: ignore the status bits that latched while masked (Sashiko)
- Burst read: latch the fifo depth on the first init only, re-deriving
  the threshold from the register on every runtime resume kept halving
  it (Sashiko)
- Burst read: do not wait when the fifo already holds words, a threshold
  crossed while the previous round was draining is discarded by the
  re-arm and would otherwise stall until the fifo fills up (Sashiko)
- Burst read: wait for an in-flight reset on the error exit, so a
  pending RST_DONE_ACK cannot complete the following transfer (Sashiko)
- Burst read: bound the drain loop by the remaining word count as well
  (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261109-cci-imp-v4-0-4dc4095dd052@oss.qualcomm.com

Changes in v4:
- Reject an oversized write with -EINVAL instead of -EOPNOTSUPP (Konrad)
- Burst read: terminate the drain loop on RD_DONE instead of on the
  expected byte count, so the transfer is never left in flight when the
  last bytes arrive on a threshold interrupt (Konrad)
- Burst read: restore the short-read sanity check that was dropped,
  now comparing bytes read against bytes expected so it covers the
  threshold and the legacy path alike (Konrad)
- Burst read: disable the RD_THRESHOLD interrupt on the error exits as
  well, not only on completion (Konrad)
- Burst read: bound the fifo drain loop by the expected word count, so
  a bogus hardware fifo level cannot turn it into an unbounded loop
- Link to v3: https://lore.kernel.org/r/20261016-cci-imp-v3-0-5ee7ec1ea1a1@oss.qualcomm.com

Changes in v3:
- Reject a write longer than the advertised limit with an error rather
  than ignoring it. (Bryan)
- Build the command words with FIELD_PREP() instead of open-coded
  shifts, which also documents the per-opcode field widths (Konrad)
- Actually program CCI_IRQ_MASK_1, the RD_PAUSE bits were being ORed
  into the value written to CCI_IRQ_MASK_0 and so never took effect
- Clear the per-transfer status on entry and stop reinitialising the
  completion in the read drain loop, as RD_DONE can fire while the
  fifo is being drained
- Link to v2: https://lore.kernel.org/r/20261013-cci-imp-v2-0-6873326b44a3@oss.qualcomm.com

Changes in v2:
- Split the HALT_ACK reset fix out into its own patch (Andi)
- Fix a typo in the "Detect capabilities from CCI_HW_VERSION" commit
  message (Andi)
- Use GENMASK()/FIELD_GET() to decode the CCI_HW_VERSION fields (Konrad)
- Derive the number of masters from the DT i2c-bus subnodes instead of
  encoding it per compatible string (Konrad)
- Add burst read support via RD_THRESHOLD/RD_PAUSE IRQs
- Link to v1: https://lore.kernel.org/r/20261004-cci-imp-v1-0-227d12cb4829@oss.qualcomm.com

---
Loic Poulain (7):
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Add burst read support
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 539 ++++++++++++++++++++++++++++++--------
 1 file changed, 427 insertions(+), 112 deletions(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

