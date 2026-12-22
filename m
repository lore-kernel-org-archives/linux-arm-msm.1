Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904745;
	b=IIMWT/4s6Lkh2wrpQP7kOyxUfL/UCP1NyYInG43VI+wv7yKCGd+ox2HFwB8HBfHGAE6j
	 KY5gpYzPoYImJ7/CaWDkg1F2dxIIt8VyE7hysnrw1MHkWm9bPByZAy7ZPcaG2O9q9NRkV
	 p2nkRKlbR4QONUQ/J7nbGUL0Iqdlh7V67hZv1cY6O2UkHwraSzCzlkom13zrOcL3K+5rG
	 FB1+H0yW+ml1yCPOeMWi8ayahdXJN9Ic23BNstRYgsNtvaGI7c6TU6b4Lr5clCQmbwAfm
	 mioZJkpr58Q9VQcUghe70krbcWoPRmJTwx4SLItOMazyHawKzScU6f95kbsV0PE76RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
	b=Ajmn9f8t1wgSQcMONA/qNBIMHqXGtaoaeQ5n7cFsuENfrZzUaUuUglo4sCdVrlC2V1fA
	 Dj7Sqr5Cn8ePNDdaEhOEOwdifxkLOHiXr1OgalDhEmxM5ehwcr0H/3hUE1TLQe7DPffbN
	 LH5ZPMOUqbiAyDh4ouGTi/sJKH+S/D5g+CjMEUCwETnLfr+laFRZGllJ+wvHSW0+6LL86
	 Hefkg5XA7U2wIkrOroqfO2J4bAKgSUK92TxmqxPse9wVEuGysESaMZpZ5UJp3OlXsE2DJ
	 R50ZaE4r0t7N1q0KD42AKiRya3Trm6niHRkiTvCKAFug5v3/jM/l2Tb3amphF+ZAVaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcd3Dpl;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4C5606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4C5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcd3Dpl
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so218326c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 17:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904744; x=1798509544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=EQcd3DplXCg2dvKmCKgN/Wk8jTMrro3gRMO7fDEgV14B9HLSVsNEYq05kPaBtVw2LG
         4/DD9dbF1jKXhzwZa/kBsMyFdpTyx509cVac41nCL9A4oX17oErW7Nb1g1zVWTmPwZjG
         AFvFJWkY9tdg2RSsy+/TyJQhHaF0mINHl4ZTpD0RqrVHK3w4569e8F9MKeecdaTLvDJM
         Vc44AaF8EOpa1RXrZA5ZR8nlaApRE6Z202SjObcvJD5fFZprbODl3RzgqkNilAbh1s9f
         9Ml2nLe3HY81afZrw40OMJtBXMA91n5ZGknGybj5Ejh0kjI/GP5rp4hSFxg3TQwl/PUA
         X66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904744; x=1798509544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=BUHGge/MtpA5EidNMMD074nhFeK9vTv64c9a7YfrGG8goga6UibZzw4UIN1l5LhAED
         8yaNi1vZXo296o4rr91SRRtSWk0zsNch0OgAltthEr3EFSw5xu/B/OfgvB7PO0DvUSVD
         xyQN9/N8hwmOWlcka6TTsl4eBAUREPyyuT8YjVG2XaWqzW8r33XLG4j/lWjrdHk/vBcx
         +mAh8hd7FFGLv9VmxuXcElMP1OqMVL/+UotkcT0SbIzrhevBLjN8ERwpZAEB0ynT6n5E
         bI+nAgKUMUEmNXZqe61vsLklFg+idDQt7gbP2gjuaAgrFS+RVqGG1wBIKOAgvot9OWBY
         zbGg==
X-Forwarded-Encrypted: i=1; AL+hErGiNR3zm+ujUlY4vy53VaJ2M1i/8q+CmLF9IHbAkQ5365AYGrw8kF8qY+JdJe/hz7tZaW83T/UIlmsbXEhM@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ0PpDPzKTecXmRt9nuR3mlIylDBnZSutz7EzM2OQVjyRoBKwR
	41YsLODR6PSCDU3Fwt1mMljpriLSsO6uAMGmVukSUo4H91Rjy16rh3+6
X-Gm-Gg: AZFdTZdGovT050zEhLen003ZQmCCDiS/UfFLTi8Oo58HWPBIqzH41VGGZ/MH0IShGkm
	ceCIgisN1jTm6N4Bz3+CIa65Al3HSODjpJjSe2z3U+UUFw5ZRqh6gufsFCvvlfPtg8EOW/HF9R5
	jQlLvMw5dJFRIzGCNf9zOiwRgStBdFIC2N1XeKX1UMBT7F4TIq1bD+8FDFCCrb7XBECCGQqKPzk
	KvzcQaeINQmO5pplsZpzQRVoGaFwd9ZjhVelRhFwItmcz5hYygSJczz6PTV2O/JHFsNUgJq4/NJ
	rWmmXCX8uQiNAN6Dq/JpBRSlg6OYZbrxqcdFDTNQUMjDVnbMLYobTxBmJoXPszJMql6ByQdph69
	Hbny0D+hpinM1iZvyIBN9d2sUERIBM+lYCkoFb+ZSMaGC3Ih76rlIk+N8W/o+WfCRMw6NZehHOF
	oyZtGtRAeSSkZ9XZ6jr+5UjLyj6vddozHqB5DssdbneNtO6vkbSPIvyZtVszEuq7JbL3QuBhgwn
	LfgbqEYE2jxKGOapuVt+I9qkwHjH9qQJCMBg3gGzMnnqv2DaCH/HYBOBKwfkHYIk6U1FmGzjYI/
	8Ph6ntc30igCpU6t+V2U1aML/DgZ85Cp/ba4gWAQq6YFamqLk4Q=
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr676741eec.24.1797904743910;
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm30446933eec.13.2026.12.21.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 21 Dec 2026 22:58:42 -0300
Message-ID: <20261222015853.1089366-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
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

On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>  	.context_fault_needs_threaded_irq = true,
>  };

In fc543b428340 as applied, and in next-20261221, these two lines are in
qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
context is the same in both structs, and git apply of this mail on
fc543b428340^ puts it in the first one (offset 27, the other hunks 33
and 37).

So qcom_smmu_500_impl0_data gets the path in icc_init and
qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
to test.
