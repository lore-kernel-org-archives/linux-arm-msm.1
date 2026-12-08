Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740219;
	b=fzWs+ExvgeJvmnfO0p05TZEQQQ+pBAD3WLpyj2jc6Y3hxBdaM/yALCiOhXjJnAJWTwcs
	 c58w5kEdBCtN2t9CzMrCemkhg+S0/UHo0AHRb8wipBYdOcEwUVPEm/TmDD8G6qnqCRcgY
	 O+gatFiWimyM/qdZ16MiwmanV7RGSz07hpUueNCpMuH851KfnHGk6Qn4Y/xBT9VLOeOVz
	 bIspo2g1CW094OArAaCC6KmN1PRd5E3f2oF+VXNhhOp8uK3JynJU7JE/EORLX5kz/akH4
	 Hj8DZ4iW7NuFlWVefUpALDhZGa/O6gLQA2cO82lIZ76sNg2P01rfILCe4O3m4kY79pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
	b=xLIXJcdLVGONj4QZ/HAxfhuXaBHthA4C2OBJAR89jzbkFbKyHqJe87orupwEnWgziDHW
	 vXfv9P3PuVwRtnIuUwyR+w4F+uAImb00AgUXPTmfqsgJHWq0MzrSR8qkUawHwnoTHzIXz
	 wIGzEtQWPrKkBhUXLVEtzIsiUiphtiXFqeFHyqojDclZUTVjgofhFSJYVQ04U4CPEq29M
	 ngMFXe7LlCUtlv3U2Xj3kWnyI/r/aB9lbZ9HTPbYFmr8ewt4oUTWZCRxKz8lEumM5/ZO1
	 R0FucFYXS/FzX3pDBjL4dB4ehF4XwM7rUg2vEQFeFAAUCczgNDmhuWiRKfyA83dQKHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F22606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 14:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F22606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so2029159b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 06:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740219; x=1797345019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=y6zubu2DzDsE+Ly4EGFvJe0s6McQUzGxsq/PulB8Hg+RHvNZLF4q4XoqOF7/pe5DzU
         CiQC6mEKrWhQAHUW8RHR3l0lM/NQ6Zfdlx0GqUPSg1XLF5uxoDT4Ijp6G6IlSR/2vw9/
         IQ8MGmL3755s7uQNx7NO1dXZx48wsHfJUknKSWIGCeokMuNGB1f244IKrFNUkDdEJQYc
         T/0+MxGqURz+lvamaojMoFe7ZRYuxPX0LXOED47cy+vW9MnS54HoqbdRtTW5lhj3SmtX
         a/mmhRaY6NNcKRF7oOziRcekF1cTavF+zPghr4OU4T5MyNXRRNGfPr+yq/T6tKxe5vqq
         Kjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740219; x=1797345019;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=csqugAlF4Zr22qBJ7y1JgwoLNwYnK33zaPs84aQISG1xYFzHr+XhssEX76gxNo+nIu
         ERz/ySY+qG0sWzAIrc+4nYUKP8jBH/fNLPmyJIsxFd5vglz51/MGF5JullSv8JsQJi0h
         egQlf0InMzSkgxI1VBZZuPRBvph8yRrIfSjgiedij9pRNtS8XImiIcgv0+14QGqEexFz
         ABNndaj/Y3BHMMhZs3K+aAdjtTyT3DONyeVbeqPa9mixJLO4A+jQpLyMdvIAwSsu0C9T
         xK2O9O2EjJiRI9Ku02G1MRxygIDA+HrIXG024A6hHDO7G3q54C+p1EMCGcC8Ybz848N6
         Gnvw==
X-Forwarded-Encrypted: i=1; AL+hErEWD7btyRRotZQpAcJEbbxMRM4agE6jkrwjysj8lF056RxyRfkfxrBYBv/P94G9gE28jVAlMiG4FtlDOgAk@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gs/YORmYL1E4V5PK6+H+xJ3Fgtm+n5kjXCbTz7R1bwstmMRLC
	/hdc43L8VA2sWkb427iFzn2Uzwz/0irjZbLhHlNl3pg+Kk14bBkKtysO
X-Gm-Gg: AZFdTZfwBTE3yrDhUDrtMXIge6OQ08bJ9NQDXpAyEmHKTy7fiSI2gbcDhHMpditD1zg
	YAPChu+5kTspYDqQlP0drFxMs/WWyp6h8kGdhuqvtvUMyE4pJgjcA8Kb/Mm1muGNSlJcpETXure
	L9eQOpR8f5O6ZmvucR7fLbgz7RHDytPy3JvXNoVNxq3rj4mrWjC8wrzgAlU+3dl+rcNJpGk6g/h
	W+0Or+XG2yIfb91lb3exYo9qifhGUpQaruTMOiy87pZTeiG04nBrU3qfTJyabIVmD3v3pgv+Qq7
	ZUnwm3QqwoCufa77Vs3xqQ+hDnx+UB++AkpjtM6ex59noXZw/TWNkYohXQBqK+ZmUq+DNkxbmxT
	eMGU+Hn5Pyc81TPgiC/6LqF4nng1tDy31CqdylSXTDwuIPLH8IMF98fki3WmqfnxK2xygrdtnor
	ZnCSrfkChiN6iHxgf7h2YNBjH737Dk23doNBHYM7n69az4MSVAW7w1ghpIcAkhiBsWSBmW/1uuo
	GEPgdJWrfvQVaBHkhNNbO0+aQEoCHykvkKGVsag+TBSy2Y7duxL8h8anSrpkT1D4fJIDEGSuL4f
	YXpYpnKnspsSbw==
X-Received: by 2002:a05:6a00:a256:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8de2a98ee7emr11856903b3a.2.1796740218688;
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm8068242b3a.38.2026.12.08.06.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Message-ID: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Date: Tue, 08 Dec 2026 06:30:18 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap no-map
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
(qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
probe, without allocating it from the pool first. The CMA pages stay
available to the page allocator for movable allocations after the
hypervisor has already revoked HLOS access to them.

Once memory pressure makes the allocator dip into the pool, the first
CPU access to such a page (e.g. folio_zero_user() on an anonymous
fault) stalls the core for good: it stops taking interrupts, including
pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
failed to stop secondary CPUs"). Nothing reaches pstore.

On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
stable. With this change the same load ran for 2+ hours, including a
stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
down to ~2 MiB, without a single hang.

Make the region no-map so it is carved out of the linear map and never
reaches the page allocator.

Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
The same pattern (reusable remote heap + qcom,vmids) is also present in
agatti.dtsi, glymur.dtsi, kodiak.dtsi, sm8750.dtsi and talos.dtsi, while
hamoa, lemans and monaco use a fixed no-map region. I could only test
sm8250. Should fastrpc instead allocate the pool before assigning it, or
refuse a reusable region? Happy to respin either way.

 arch/arm64/boot/dts/qcom/sm8250.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -867,9 +867,8 @@ cdsp_secure_heap: memory@8bf00000 {
 		};

 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
-			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x80000000 0x0 0x80000000>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
--
2.47.0
